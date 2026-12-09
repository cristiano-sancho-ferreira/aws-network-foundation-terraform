variable "alias" {
  description = "Alias for the KMS Key"
  default     = "alias/sdlf-new-kms-key"

}

variable "description" {
  description = "KMS Key description"
  default     = null
}

variable "key_policy" {
  description = "JSON of kms Key policy"
  default     = null
}

variable "enable_key_rotation" {
  description = "Enable KMS key rotation"
  default     = false
}

variable "common_tags" {
  description = "Common tags of the project"
  default     = null
}
