
variable "key_name" {
  description = "Mahesh_P.pem"
  type        = string
}

variable "ssh_cidr" {
  description = "Your public IP address followed by /32"
  type        = string
}

variable "github_repo" {
  description = "https://github.com/maheshputhi/dockerized-website-terraform.git"
  type        = string
}
