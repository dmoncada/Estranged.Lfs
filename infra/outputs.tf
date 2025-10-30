output "lfs_endpoint" {
  description = "The Git LFS endpoint to use"
  value       = "https://${aws_api_gateway_rest_api.rest_api.id}.execute-api.${var.aws_region}.amazonaws.com/${aws_api_gateway_stage.lfs_stage.stage_name}"
}
