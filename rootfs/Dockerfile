ARG CODENAME
ARG DEV_REGISTRY
FROM ${DEV_REGISTRY}/drycc/base:${CODENAME}

ARG PYTHON_VERSION="3.15"
ARG CODECOV_VERSION="11.3.2"

COPY . /
ENV PIP_DISABLE_ROOT_WARNING=1
RUN install-packages libssl-dev gcc g++; \
  install-stack python $PYTHON_VERSION; \
  . init-stack; \
  set -eux; \
  pip3 install --disable-pip-version-check --no-cache-dir -r dev_requirements.txt; \
  case "$(uname -m)" in \
    x86_64) CODECOV_PLATFORM=linux; CODECOV_SHA256=8e1bfb71661378530f6ea21e82b414095899e565cbb4cf555c613064be17b973 ;; \
    aarch64) CODECOV_PLATFORM=linux_arm64; CODECOV_SHA256=a4b71cac685742e272e7cfd4a390cafc3736f57ebc3cf7ba2e24010f19c7f23f ;; \
    *) echo "Unsupported architecture: $(uname -m)" >&2; exit 1 ;; \
  esac; \
  curl -fsSL "https://github.com/codecov/codecov-cli/releases/download/v${CODECOV_VERSION}/codecovcli_${CODECOV_PLATFORM}" -o /tmp/codecovcli; \
  echo "${CODECOV_SHA256}  /tmp/codecovcli" | sha256sum -c -; \
  install -m 0755 /tmp/codecovcli /usr/local/bin/codecovcli; \
  rm /tmp/codecovcli; \
  codecovcli --version
