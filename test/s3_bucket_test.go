package main

import (
	"testing"

	"github.com/gruntwork-io/terratest/modules/aws"
	"github.com/gruntwork-io/terratest/modules/terraform"
	"github.com/stretchr/testify/assert"
)

func TestMinimalS3Bucket(t *testing.T) {
	awsRegion := "us-east-1"

	terraformOptions := &terraform.Options{
		TerraformDir: "../",
		EnvVars: map[string]string{
			"AWS_DEFAULT_REGION": awsRegion,
		},
	}

	defer terraform.Destroy(t, terraformOptions)
	terraform.InitAndApply(t, terraformOptions)

	bucketName := terraform.Output(t, terraformOptions, "bucket_name")

	// Test 1: Verify bucket exists
	t.Run("BucketExists", func(t *testing.T) {
		// This function definitely exists
		aws.AssertS3BucketExists(t, awsRegion, bucketName)
	})

	// Test 2: Verify bucket region
	t.Run("BucketRegion", func(t *testing.T) {
		// This function definitely exists
		region := aws.GetS3BucketRegion(t, awsRegion, bucketName)
		assert.Equal(t, awsRegion, region)
	})
}