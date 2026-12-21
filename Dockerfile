FROM ruby:3.3-slim
RUN apt-get update -y \
 && apt-get install -y --no-install-recommends build-essential git \
 && rm -rf /var/lib/apt/lists/*
ENV LANG=C.UTF-8 LC_ALL=C.UTF-8
WORKDIR /srv/jekyll
COPY Gemfile Gemfile.lock* ./
RUN bundle install --jobs 4
EXPOSE 8080
CMD ["bundle", "exec", "jekyll", "serve", "--host", "0.0.0.0", "--port", "8080", "--force_polling", "--destination", "/tmp/_site"]
