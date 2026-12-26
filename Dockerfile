FROM cgr.dev/chainguard/ruby:latest-dev@sha256:7dc602faf434e394617b22c8057c16f2376686a3f169f7a7c562e0c86d80a884 AS builder
WORKDIR /work

ENV GEM_HOME=/work/vendor
ENV BUNDLE_PATH=/work/vendor
COPY Gemfile Gemfile.lock /work/
RUN gem install bundler --version 4.0.22 --no-document \
    && bundle config set deployment true \
    && bundle config set without 'development test' \
    && bundle install --jobs 4

FROM cgr.dev/chainguard/ruby:latest@sha256:0603dc8b6bfd5140c8abef45e7d85f6f3d6729dd8e25be7011a9c2182ae15df6
WORKDIR /work

ENV GEM_HOME=/work/vendor/ruby/4.0.0

COPY --from=builder /work/ /work/
COPY app.rb /work/
EXPOSE 4567

ENTRYPOINT ["ruby", "app.rb"]
