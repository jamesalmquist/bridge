# Grover configuration for PDF generation
Grover.configure do |config|
  config.options = {
    format: 'A4',
    margin: {
      top: '0.5in',
      right: '0.5in',
      bottom: '0.5in',
      left: '0.5in'
    },
    prefer_css_page_size: true,
    emulate_media: 'screen'
  }
end
