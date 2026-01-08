resource "aws_synthetics_canary" "this" {
    name = var.name
    artifact_s3_location = var.artifact_s3_location
    execution_role_arn = var.execution_role_arn
    runtime_version = var.runtime_version
    start_canary = var.start_canary

    schedule = {
        expression = var.schedule_expression
    }

    run_config {
        timeout_in_seconds = 60
    }

    handler = var.script_handler

    code {
        handler = var.script_handler
        script  = var.script_code
    }

    dynamic "vpc_config" {
        for_each = var.vpc_config == null ? [] : [var.vpc_config]
    }

    content {
        subnet_ids         = vpc_config.value.subnet_ids
        security_group_ids = vpc_config.value.security_group_ids
    }
    
  tags = var.tags
}

