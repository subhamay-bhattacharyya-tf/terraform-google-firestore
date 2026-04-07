package test

import (
	"fmt"
	"strings"
	"testing"
	"time"

	"github.com/gruntwork-io/terratest/modules/random"
	"github.com/gruntwork-io/terratest/modules/terraform"
	"github.com/stretchr/testify/require"
)

// TestFilestoreInstanceBasic tests creating a basic BASIC_HDD Filestore instance.
func TestFilestoreInstanceBasic(t *testing.T) {
	t.Parallel()

	retrySleep := 10 * time.Second
	unique := strings.ToLower(random.UniqueId())
	baseName := fmt.Sprintf("tt-%s", unique)
	projectID := mustEnv(t, "GOOGLE_CLOUD_PROJECT")

	tfOptions := &terraform.Options{
		TerraformDir: "..",
		NoColor:      true,
		Vars: map[string]interface{}{
			"environment":  "devl",
			"project_code": "tt",
			"region":       "us-central1",
			"firestore_instance_config": map[string]interface{}{
				"base_name":   baseName,
				"capacity_gb": 1024,
				"network":     "default",
				"location":    "us-central1-a",
				"tier":        "BASIC_HDD",
			},
		},
	}

	defer terraform.Destroy(t, tfOptions)
	terraform.InitAndApply(t, tfOptions)

	time.Sleep(retrySleep)

	outputName := terraform.Output(t, tfOptions, "instance_name")
	require.Contains(t, outputName, baseName, "instance_name should contain the base_name")

	outputTier := terraform.Output(t, tfOptions, "tier")
	require.Equal(t, "BASIC_HDD", outputTier, "tier should match the configured value")

	outputLocation := terraform.Output(t, tfOptions, "location")
	require.Equal(t, "us-central1-a", outputLocation, "location should match the configured zone")

	outputProject := terraform.Output(t, tfOptions, "project")
	require.Equal(t, projectID, outputProject, "project should match GOOGLE_CLOUD_PROJECT")
}
