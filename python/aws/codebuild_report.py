# import boto3
# from datetime import datetime, timezone, timedelta
#
# # --- CONFIGURATION ---
# # Add your list of pipelines here
# PIPELINES = [
#     'accDelivererServicePipelineStack-PipelineC660917D-1A96NV6F87AVJ',
#     'accComplaintServicePipelineStack-PipelineC660917D-13EF8HI3UIZ18',
#     'accDelayServicePipelineStack-PipelineC660917D-88VT18YWOJBM'
# ]
#
# # Set the date when you moved to GitHub/CloudSmith (Format: YYYY, MM, DD)
# MIGRATION_DATE = datetime(2026, 3, 2, tzinfo=timezone.utc)
#
# # The AWS SSO Profile you want to use
# PROFILE_NAME = 'DISTRIBUTIE-769369456184'
#
# def generate_reports():
#     print(f"Authenticating with AWS profile: {PROFILE_NAME}...")
#
#     # Create a session using your specific SSO profile ONCE
#     session = boto3.Session(profile_name=PROFILE_NAME)
#     client = session.client('codepipeline')
#     paginator = client.get_paginator('list_pipeline_executions')
#
#     # Iterate through the list of pipelines
#     for pipeline_name in PIPELINES:
#         before_durations = []
#         after_durations = []
#
#         print(f"\nFetching data for pipeline: {pipeline_name}...")
#
#         try:
#             # Iterate through all historical runs for the specific pipeline
#             for page in paginator.paginate(pipelineName=pipeline_name):
#                 for execution in page['pipelineExecutionSummaries']:
#                     # We only want successful runs to avoid skewed data
#                     if execution['status'] != 'Succeeded':
#                         continue
#
#                     start_time = execution['startTime']
#                     end_time = execution['lastUpdateTime']
#                     duration = (end_time - start_time).total_seconds()
#
#                     if start_time < MIGRATION_DATE:
#                         before_durations.append(duration)
#                     else:
#                         after_durations.append(duration)
#         except Exception as e:
#             print(f"Error fetching data for {pipeline_name}: {e}")
#             continue
#
#         # --- CALCULATE AVERAGES ---
#         def calc_average(durations):
#             return sum(durations) / len(durations) if durations else 0
#
#         avg_before = calc_average(before_durations)
#         avg_after = calc_average(after_durations)
#
#         # --- PRINT THE REPORT ---
#         print("\n" + "="*80)
#         print(f" PIPELINE PERFORMANCE REPORT: {pipeline_name}")
#         print("="*80)
#         print(f"Migration Date Split: {MIGRATION_DATE.strftime('%Y-%m-%d')}")
#
#         print(f"\n[BEFORE MIGRATION]")
#         print(f"Total Successful Runs: {len(before_durations)}")
#         print(f"Average Duration:      {timedelta(seconds=int(avg_before))}")
#
#         print(f"\n[AFTER MIGRATION]")
#         print(f"Total Successful Runs: {len(after_durations)}")
#         print(f"Average Duration:      {timedelta(seconds=int(avg_after))}")
#
#         if avg_after > avg_before and avg_before > 0:
#             diff = avg_after - avg_before
#             percent_increase = (diff / avg_before) * 100
#             print(f"\nPerformance decreased by {timedelta(seconds=int(diff))} ({percent_increase:.1f}%)")
#         elif avg_before > avg_after and avg_after > 0:
#             diff = avg_before - avg_after
#             # Note: Fixed a small typo from your original script here (\P to \nP)
#             print(f"\nPerformance improved by {timedelta(seconds=int(diff))}")
#         print("="*80)
#
# if __name__ == '__main__':
#     generate_reports()
from datetime import datetime, timezone, timedelta

import boto3

# --- CONFIGURATION ---
PIPELINES = [
    'accDelivererServicePipelineStack-PipelineC660917D-1A96NV6F87AVJ',
    'accComplaintServicePipelineStack-PipelineC660917D-13EF8HI3UIZ18',
    'accDelayServicePipelineStack-PipelineC660917D-88VT18YWOJBM'
]

MIGRATION_DATE = datetime(2026, 3, 2, tzinfo=timezone.utc)
PROFILE_NAME = 'DISTRIBUTIE-769369456184'


def generate_reports():
    print(f"Authenticating with AWS profile: {PROFILE_NAME}...")
    session = boto3.Session(profile_name=PROFILE_NAME)
    client = session.client('codepipeline')

    pipeline_paginator = client.get_paginator('list_pipeline_executions')
    action_paginator = client.get_paginator('list_action_executions')

    for pipeline_name in PIPELINES:
        print(f"\nFetching data for pipeline: {pipeline_name}...")

        # Dictionary to hold durations per step/action
        # Format: {'ActionName': {'before': [], 'after': []}}
        step_metrics = {}

        try:
            for page in pipeline_paginator.paginate(pipelineName=pipeline_name):
                for execution in page['pipelineExecutionSummaries']:
                    if execution['status'] != 'Succeeded':
                        continue

                    execution_id = execution['pipelineExecutionId']
                    start_time = execution['startTime']
                    is_before = start_time < MIGRATION_DATE

                    # Fetch the individual steps (actions) for this specific run
                    action_pages = action_paginator.paginate(
                        pipelineName=pipeline_name,
                        filter={'pipelineExecutionId': execution_id}
                    )

                    for action_page in action_pages:
                        for action in action_page.get('actionExecutionDetails', []):
                            # Ensure the action actually completed successfully
                            if action.get('status') != 'Succeeded':
                                continue

                            action_name = action['actionName']
                            a_start = action.get('startTime')
                            a_end = action.get('lastUpdateTime')

                            if not a_start or not a_end:
                                continue

                            duration = (a_end - a_start).total_seconds()

                            # Initialize the step in our dictionary if it's new
                            if action_name not in step_metrics:
                                step_metrics[action_name] = {'before': [], 'after': []}

                            # Append the duration to the correct era
                            if is_before:
                                step_metrics[action_name]['before'].append(duration)
                            else:
                                step_metrics[action_name]['after'].append(duration)

        except Exception as e:
            print(f"Error fetching data for {pipeline_name}: {e}")
            continue

        # --- CALCULATE AVERAGES AND PRINT REPORT ---
        def calc_average(durations):
            return sum(durations) / len(durations) if durations else 0

        print("\n" + "=" * 85)
        print(f" PIPELINE STEP PERFORMANCE REPORT: {pipeline_name}")
        print("=" * 85)
        print(f"Migration Date Split: {MIGRATION_DATE.strftime('%Y-%m-%d')}")
        print("-" * 85)
        print(f"{'STEP / ACTION':<25} | {'AVG BEFORE':<15} | {'AVG AFTER':<15} | {'CHANGE'}")
        print("-" * 85)

        # Iterate through our collected metrics and print rows
        # Define your exact chronological order here
        ordered_steps = ['Source', 'Build', 'Deploy']

        # Helper function to handle the math and printing
        def print_step_row(step_name, metrics_data):
            avg_before = calc_average(metrics_data['before'])
            avg_after = calc_average(metrics_data['after'])

            str_before = str(timedelta(seconds=int(avg_before))) if metrics_data['before'] else "No data"
            str_after = str(timedelta(seconds=int(avg_after))) if metrics_data['after'] else "No data"

            change_str = "N/A"
            if avg_before > 0 and avg_after > 0:
                if avg_after > avg_before:
                    diff = avg_after - avg_before
                    pct = (diff / avg_before) * 100
                    change_str = f"Slower by {timedelta(seconds=int(diff))} (+{pct:.1f}%)"
                elif avg_before > avg_after:
                    diff = avg_before - avg_after
                    change_str = f"Faster by {timedelta(seconds=int(diff))}"
                else:
                    change_str = "No change"

            print(f"{step_name:<25} | {str_before:<15} | {str_after:<15} | {change_str}")

        # 1. Print the known steps in the exact order requested
        for step in ordered_steps:
            if step in step_metrics:
                print_step_row(step, step_metrics[step])

        # 2. Catch any unexpected steps (just in case you add 'Test' later)
        for step, metrics in step_metrics.items():
            if step not in ordered_steps:
                print_step_row(step, metrics)

        print("=" * 85)


if __name__ == '__main__':
    generate_reports()
