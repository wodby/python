# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := python
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_3.11.18-alpine := sha256:59604d75b47cfb5aa59c56705a74c886877b09a68f9f2b3e16e7b95a0d504a5d
BASE_IMAGE_DIGEST_3.12.16-alpine := sha256:cacea6413405af7efdaae645a67f890109dc8a3b5f138162491a2e56e87306a8
BASE_IMAGE_DIGEST_3.13.18-alpine := sha256:2dafa4c95926379dcc636436837cce19e084c7c42cf65f141e011529febca06e
BASE_IMAGE_DIGEST_3.14.11-alpine := sha256:9d944bbbe74e157fd2489f44c5217fdf29c5edde90a11f1a99626570ae0ce193
BASE_IMAGE_DIGEST_3.15.3-alpine := sha256:13776e2caf0d34b5e76aedb7cec8682d4912b694e2cfda15ec7391124c1d211b

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
