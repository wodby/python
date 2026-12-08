# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := python
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_3.11.18-alpine := sha256:a10f809ab1427854290907316e1b8a76e4e2ab781cbf1138f42cdeb70f4c665c
BASE_IMAGE_DIGEST_3.12.16-alpine := sha256:f78d4aeebc7903c6a445e7480e2d765dc0f67e6d235564e66f1f556172e60612
BASE_IMAGE_DIGEST_3.13.18-alpine := sha256:758d04216452bb905dc25d2c34792b88c111eb4306b754a4cabb655293fca8a5
BASE_IMAGE_DIGEST_3.14.10-alpine := sha256:9585527f17c3a40b81ccc6ddaedf7c50752e761dab54968009f7a4b634d4cc67
BASE_IMAGE_DIGEST_3.15.2-alpine := sha256:5958ff510401d845cd39ae2c4a56503425026b4a9b344d86df5454918adbee79

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
