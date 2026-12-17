FROM composer:2.11.4@sha256:d301f89c4b4af25be5c735b80cac42e3caaa06c638006b10fa81ab39c4d92646

COPY . /

WORKDIR /

RUN for d in extensions/*/ skins/*/; do [ -f "$d/composer.json" ] && (cd "$d" && pwd && composer install --no-dev); done || true
