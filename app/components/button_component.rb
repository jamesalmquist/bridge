class ButtonComponent < ViewComponent::Base
  def initialize(text:, variant: 'primary')
    @text = text
    @variant = variant
  end

  private

  attr_reader :text, :variant

  def classes
    base_classes = 'px-4 py-2 rounded font-medium transition-colors duration-200'
    variant_classes = case variant
                      when 'primary'
                        'bg-blue-600 text-white hover:bg-blue-700'
                      when 'secondary'
                        'bg-gray-600 text-white hover:bg-gray-700'
                      when 'danger'
                        'bg-red-600 text-white hover:bg-red-700'
                      else
                        'bg-gray-600 text-white hover:bg-gray-700'
                      end

    "#{base_classes} #{variant_classes}"
  end
end
