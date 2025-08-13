class SampleJob < ApplicationJob
  queue_as :default

  def perform(message = 'Hello from Sidekiq!')
    Rails.logger.info "SampleJob performed with message: #{message}"
    # Simulate some work
    sleep(2)
    Rails.logger.info 'SampleJob completed successfully!'
  end
end
