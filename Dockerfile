FROM golang:1.24 AS golang
RUN go install -v -ldflags "-s -w" github.com/progrium/entrykit/cmd@latest

FROM ruby:3.4.4

COPY --from=golang /go/bin/cmd /bin/entrykit
RUN entrykit --symlink

RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs \
    yarn

WORKDIR /myapp

COPY Gemfile Gemfile.lock ./

RUN gem install bundler && bundle install

COPY . /myapp

EXPOSE 3000

ENTRYPOINT [ \
    "prehook", \
    "ruby -v",\
    "bundle install", \
    "rm -f tmp/pids/server.pid", \
    "--" \
    ]