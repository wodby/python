# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := python
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_3.11.18-alpine := sha256:59604d75b47cfb5aa59c56705a74c886877b09a68f9f2b3e16e7b95a0d504a5d
BASE_IMAGE_DIGEST_3.12.16-alpine := sha256:cacea6413405af7efdaae645a67f890109dc8a3b5f138162491a2e56e87306a8
BASE_IMAGE_DIGEST_3.13.18-alpine := sha256:8451adc2cf05f2fb0c76ef80e3a9f9b6866b1d20137f6d39e9dc955c41cb7f56
BASE_IMAGE_DIGEST_3.14.11-alpine := sha256:f7fe79c2ed17558835aaeeaa1a5236a14834ce5341bd1ef89d93646b9feaa7b3
BASE_IMAGE_DIGEST_3.15.3-alpine := sha256:93eab76ffab2e66f6de1d23462282416ab6f0d99938f18d5f2d2ba4fc3845b23

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
