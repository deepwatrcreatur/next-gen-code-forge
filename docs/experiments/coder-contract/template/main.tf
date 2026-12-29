terraform {
  required_providers {
    coder = { source = "coder/coder" }
    null  = { source = "hashicorp/null" }
  }
}

variable "lab" {
  type        = string
  description = "Absolute path of the lab directory on the Coder host"
}

variable "scope" {
  type        = string
  default     = "all"
  description = "Agent token scope: all (Coder's default) or no_user_data"
}

data "coder_workspace" "me" {}
data "coder_workspace_owner" "me" {}

resource "coder_agent" "main" {
  os            = "linux"
  arch          = "amd64"
  api_key_scope = var.scope
  env = {
    GIT_AUTHOR_NAME     = data.coder_workspace_owner.me.name
    GIT_AUTHOR_EMAIL    = data.coder_workspace_owner.me.email
    GIT_COMMITTER_NAME  = data.coder_workspace_owner.me.name
    GIT_COMMITTER_EMAIL = data.coder_workspace_owner.me.email
  }
}

resource "coder_script" "contract" {
  agent_id     = coder_agent.main.id
  display_name = "contract"
  run_on_start = true
  script       = file("${path.module}/guest.sh")
}

resource "null_resource" "vm" {
  count = data.coder_workspace.me.start_count
  triggers = {
    dir   = "${var.lab}/vms/${data.coder_workspace.me.id}"
    token = sha256(coder_agent.main.token)
  }
  provisioner "local-exec" {
    command     = "sh ${path.module}/start-vm.sh"
    environment = { VM_DIR = self.triggers.dir, LAB = var.lab, TOKEN = coder_agent.main.token }
  }
  provisioner "local-exec" {
    when    = destroy
    command = "kill $(cat ${self.triggers.dir}/qemu.pid) || true; sleep 2"
  }
}
