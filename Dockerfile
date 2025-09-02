FROM ruby:3.2-alpine
WORKDIR /app

# Build and install the kuberhealthy-client gem
COPY kuberhealthy-client.gemspec .
COPY lib ./lib
RUN gem build kuberhealthy-client.gemspec \
    && gem install kuberhealthy-client-*.gem \
    && rm kuberhealthy-client-*.gem

# Copy the example check script
COPY exampleCheck.rb ./exampleCheck.rb

CMD ["ruby", "/app/exampleCheck.rb"]
