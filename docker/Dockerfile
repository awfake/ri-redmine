# Build from the repository root: docker build -f docker/Dockerfile .
FROM redmine:6.1.7

# Set by the base image. production.rb would then replace the JSON logger from additional_environment.rb.
ENV RAILS_LOG_TO_STDOUT=

COPY docker/Gemfile.local ./
COPY docker/additional_environment.rb config/

# Redmine's Gemfile picks DB gems from database.yml, so give it one for the build only.
# The entrypoint writes the real one, and its `bundle check` then passes without a download.
RUN printf 'production:\n  adapter: postgresql\n' > config/database.yml \
 && bundle install \
 && rm config/database.yml \
 && chmod 666 Gemfile.lock
