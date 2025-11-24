FROM hugomods/hugo:exts AS builder

ARG HUGO_BASEURL=https://pauljako.de

ENV HUGO_BASEURL=${HUGO_BASEURL}


COPY . /src

WORKDIR /src

RUN hugo --minify --enableGitInfo

# Copy the generated files to keep the image as small as possible.

FROM hugomods/hugo:nginx


COPY --from=builder /src/public /site
