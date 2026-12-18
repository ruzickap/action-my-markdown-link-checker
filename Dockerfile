FROM node:current-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

LABEL maintainer="Petr Ruzicka <petr.ruzicka@gmail.com>"
LABEL repository="https://github.com/ruzickap/action-my-markdown-link-checker"
LABEL homepage="https://github.com/ruzickap/action-my-markdown-link-checker"

SHELL ["/bin/ash", "-eo", "pipefail", "-c"]

COPY package.json package-lock.json /opt/app/

ENV PATH="/opt/app/node_modules/.bin:${PATH}"

RUN set -eux && \
    apk --update --no-cache add bash fd && \
    npm ci --omit=dev --prefix /opt/app

COPY entrypoint.sh /entrypoint.sh

USER 65534

WORKDIR /mnt

HEALTHCHECK NONE

ENTRYPOINT [ "/entrypoint.sh" ]
