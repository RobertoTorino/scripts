package main

import (
	"context"
	"fmt"
	"github.com/aws/aws-lambda-go/lambda"
	"github.com/aws/aws-sdk-go-v2/aws"
	"github.com/aws/aws-sdk-go-v2/config"
	"github.com/aws/aws-sdk-go-v2/service/ec2"
	"github.com/aws/aws-sdk-go-v2/service/ec2/types"
	"github.com/aws/aws-sdk-go-v2/service/ssm"
	"log"
)

// UpdateSSMEvent Event structure for updating the SSM parameter
type UpdateSSMEvent struct {
	ParameterName string `json:"parameter_name"`
	TagKey        string `json:"tag_key"`
	TagValue      string `json:"tag_value"`
	Description   string `json:"description"`
	DryRun        bool   `json:"dry_run"`
}

// This Function takes an event containing the ParameterName, TagKey, TagValue, and Description.
// It finds the latest AMI matching the specified criteria and updates the SSM parameter with its ID.
func findLatestAmi(ctx context.Context, tagKey, tagValue, description string) (string, error) {
	// Load AWS configuration
	cfg, err := config.LoadDefaultConfig(ctx)
	if err != nil {
		log.Fatalf("failed to load AWS configuration: %v", err)
	}
	svc := ec2.NewFromConfig(cfg)

	// Define filters
	filters := []types.Filter{
		{
			Name:   aws.String(fmt.Sprintf("tag:%s", tagKey)),
			Values: []string{tagValue},
		},
		{
			Name:   aws.String("state"),
			Values: []string{"available"}, // Ensure only available AMIs are returned
		},
	}

	// Optional: Add description filter if provided
	if description != "" {
		filters = append(filters, types.Filter{
			Name:   aws.String("description"),
			Values: []string{description},
		})
	}

	// Prepare the DescribeImagesInput
	input := &ec2.DescribeImagesInput{
		Filters: filters,
	}

	// Fetch AMIs
	result, err := svc.DescribeImages(ctx, input)
	if err != nil {
		return "", fmt.Errorf("failed to describe AMIs: %v", err)
	}

	// Check if any images were found
	if len(result.Images) == 0 {
		return "", fmt.Errorf("no AMIs found matching the criteria")
	}

	// Find the latest AMI by CreationDate
	var latestAmi *types.Image
	for _, image := range result.Images {
		if latestAmi == nil || aws.ToString(image.CreationDate) > aws.ToString(latestAmi.CreationDate) {
			latestAmi = &image
		}
	}

	// Ensure a latest AMI was found
	if latestAmi == nil {
		return "", fmt.Errorf("no AMIs found after filtering")
	}

	// Log and return the latest AMI ID
	log.Printf("Latest AMI found: ID=%s, Name=%s, CreationDate=%s", aws.ToString(latestAmi.ImageId), aws.ToString(latestAmi.Name), aws.ToString(latestAmi.CreationDate))
	return aws.ToString(latestAmi.ImageId), nil
}

// Function to update SSM Parameter with the new AMI ID
func updateSSMParameter(amiID, parameterName, region string) error {
	cfg, err := config.LoadDefaultConfig(context.Background(), config.WithRegion(region))
	if err != nil {
		log.Fatalf("failed to load AWS configuration: %v", err)
	}
	ssmClient := ssm.NewFromConfig(cfg)

	_, err = ssmClient.PutParameter(context.Background(), &ssm.PutParameterInput{
		Name:      aws.String(parameterName),
		Value:     aws.String(amiID),
		Type:      "String",
		Overwrite: aws.Bool(true),
	})
	if err != nil {
		log.Printf("Failed to update SSM parameter: %v", err)
		return err
	}
	log.Printf("Updated SSM parameter '%s' with AMI ID: %s\n", parameterName, amiID)
	return nil
}

func HandleRequest(ctx context.Context, event UpdateSSMEvent) error {
	log.Printf("Received event: %+v", event)
	if event.ParameterName == "" || event.TagKey == "" || event.TagValue == "" || event.Description == "" {
		return fmt.Errorf("invalid input: parameter_name, tag_key, tag_value, and description are required")
	}
	log.Printf("Starting to process event for parameter: %s", event.ParameterName)

	amiID, err := findLatestAmi(ctx, event.TagKey, event.TagValue, event.Description)
	if err != nil {
		log.Printf("Error finding latest AMI: %v", err)
		return fmt.Errorf("no AMI found matching the criteria")
	}
	log.Printf("Captured AMI ID: %s", amiID)

	// Dry-run mode check
	if event.DryRun {
		log.Printf("Dry run mode enabled. Skipping update to Parameter Store for '%s'.", event.ParameterName)
		return nil
	}

	// Update the SSM Parameter Store
	log.Printf("Updating SSM Parameter Store with AMI ID: %s", amiID)
	return updateSSMParameter(amiID, event.ParameterName, "eu-west-1")
}

func main() {
	lambda.Start(HandleRequest)
}
