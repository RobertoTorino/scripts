#!/usr/local/bin/python3.11

# python3 get_available_resource_types.py --regions eu-west-1,us-east-1
import argparse
import concurrent.futures
import json
import sys
from datetime import datetime  # Import the datetime module

import boto3
import botocore.config
from botocore.exceptions import NoCredentialsError

# source /Users/wolf003/IdeaProjects/_my-projects/remediation/venv/bin/activate pip3 install git+boto3

boto_config = botocore.config.Config(
    retries={
        "total_max_attempts": 5,
        "mode": "standard"
    }
)


def get_available_resource_types(region):
    """
    Returns a list of resource types that are supported in a region by querying the CloudFormation registry.
    """
    resource_types = set()
    cloudformation_client = boto3.client(
        "cloudformation",
        region_name=region,
        config=boto_config
    )
    provisioning_types = ("FULLY_MUTABLE", "IMMUTABLE")
    for provisioning_type in provisioning_types:
        call_params = {
            "Type": "RESOURCE",
            "Visibility": "PUBLIC",
            "ProvisioningType": provisioning_type,
            "DeprecatedStatus": "LIVE",
            "Filters": {
                "Category": "AWS_TYPES"
            }
        }
        while True:
            cloudformation_response = cloudformation_client.list_types(
                **call_params
            )
            for full_type in cloudformation_response["TypeSummaries"]:
                resource_types.add(full_type["TypeName"])
            try:
                call_params["NextToken"] = cloudformation_response["NextToken"]
            except KeyError:
                break

    return sorted(resource_types)


def get_resources(region, available_resource_type):
    """
    Returns a list of resources of the given resource type discovered in the given region. Uses the "List" operation
    of the Cloud Control API. If the API call failed, an empty list is returned. If the API call likely failed because
    of permission issues, an additional flag is set in the return value.
    """
    print("{}, {}".format(region, available_resource_type))
    collected_resources = []
    the_list_operation_was_denied = False

    cloudcontrol_client = boto3.client(
        "cloudcontrol",
        region_name=region,
        config=boto_config
    )
    call_params = {"TypeName": available_resource_type}
    try:
        while True:
            cloudcontrol_response = cloudcontrol_client.list_resources(
                **call_params
            )
            for resource in cloudcontrol_response["ResourceDescriptions"]:
                collected_resources.append(resource["Identifier"])
            try:
                call_params["NextToken"] = cloudcontrol_response["NextToken"]
            except KeyError:
                break

    except Exception as ex:
        # Exceptions that can occur with the Cloud Control API: for instance the caller lacks permissions:
        # UnsupportedActionException, InvalidRequestException, GeneralServiceException, ResourceNotFoundException,
        # HandlerInternalFailureException, AccessDeniedException, AuthorizationError,
        # resources for these resource types cannot be listed.

        # flag when the "List" operation was denied
        exception_msg = str(ex).lower()
        for keyword in ("denied", "authorization", "authorized"):
            if keyword in exception_msg:
                the_list_operation_was_denied = True
                break

    return available_resource_type, the_list_operation_was_denied, sorted(collected_resources)


if __name__ == "__main__":
    # Parse target region(s).
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--regions",
        required=True,
        help="comma-separated list of targeted AWS regions"
    )
    args = parser.parse_args()

    # Check if regions are provided.
    if not args.regions:
        print("Error: No target regions provided.")
        sys.exit(1)

    target_regions = [region for region in args.regions.split(",") if region]

    # Test for valid credentials.
    sts_client = boto3.client("sts", config=boto_config)
    try:
        sts_response = sts_client.get_caller_identity()
    except NoCredentialsError:
        print("No AWS credentials configured")
        sys.exit(1)

    # Result collection structure.
    result_collection = {
        "_metadata": {
            "account_id": sts_response["Account"],
            "account_principal": sts_response["Arn"],
            "denied_list_operations": {},
        },
        "regions": {}
    }
    for region in target_regions:
        result_collection["regions"][region] = {}
        result_collection["_metadata"]["denied_list_operations"][region] = []

    # a higher number of threads leads to API throttling ThreadPoolExecutor is a class from the concurrent.futures
    # module that provides a high-level interface for asynchronously executing callables in separate threads.
    # max_workers is an optional argument that determines the maximum number of worker threads in the pool. resources
    # for each target region Resources for each target region. resources for each target region
    print("Analyzing account ID {}".format(sts_response["Account"]))
    for region in target_regions:
        available_resource_types = get_available_resource_types(region)

        # a higher number of threads leads to API throttling
        with concurrent.futures.ThreadPoolExecutor(max_workers=4) as executor:
            futures = []
            for resource_type in available_resource_types:
                future = executor.submit(get_resources, region, resource_type)
                futures.append(future)

            for future in concurrent.futures.as_completed(futures):
                resource_type, list_operation_was_denied, resources = future.result()
                if list_operation_was_denied:
                    result_collection["_metadata"]["denied_list_operations"][region].append(
                        resource_type
                    )
                if resources:
                    result_collection["regions"][region][resource_type] = resources

        result_collection["_metadata"]["denied_list_operations"][region].sort()

    # write results to file with date and time appended
    current_datetime = datetime.now().strftime("%Y%m%d_%H%M%S")
    output_file_name = "resources_{}_{}.json".format(
        sts_response["Account"],
        current_datetime,
    )
    with open(output_file_name, "w") as out_file:
        json.dump(result_collection, out_file, indent=2, sort_keys=True)

    print("Output file written to {}".format(output_file_name))
