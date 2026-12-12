FROM cgr.dev/chainguard/ruby:latest-dev@sha256:b3e852a523fac55410decfd7cd95ef26fb04b9af0e4cc3c53a72732e33e71ca6 AS builder
WORKDIR /work

ENV GEM_HOME=/work/vendor
ENV BUNDLE_PATH=/work/vendor
COPY Gemfile Gemfile.lock /work/
RUN gem install bundler --version 4.0.22 --no-document \
    && bundle config set deployment true \
    && bundle config set without 'development test' \
    && bundle install --jobs 4

FROM cgr.dev/chainguard/ruby:latest@sha256:ba3c82d62ee695f2e59405f019f80cb76835c06bb9fe14dc780caba1353b7ac7
WORKDIR /work

ENV GEM_HOME=/work/vendor/ruby/4.0.0

COPY --from=builder /work/ /work/
COPY app.rb /work/
EXPOSE 4567

ENTRYPOINT ["ruby", "app.rb"]
