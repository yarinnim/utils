#! /usr/bin/bash

source ../../bin/build-deploy/common-build.sh
set -e

# Vite inlines these while the image is built. docker compose only interpolates
# exported variables, so an unexported VITE_API_BASE_URL is baked in as empty
# and the SPA calls /api on its own host.
export VITE_API_BASE_URL="${VITE_API_BASE_URL-}"
export VITE_I18N_LOCALE="${VITE_I18N_LOCALE-en}"
export VITE_APP_NAME="${VITE_APP_NAME-}"

# As the web build need to add the web enviroment as sufix,
# so we need to adjust the image with env as suffix

function touch_build_info() {
  REGISTRY_IMAGE_PATH+="_${APP_ENV}"
  REGISTRY_IMAGE_FULL_PATH="${REGISTRY_IMAGE_PATH}:${IMAGE_VERSION}"
}

validate "${@}"
touch_build_info
show_build_info
build
push_built_image "$BUILD_LOCAL_ONLY"
generate_build_env
