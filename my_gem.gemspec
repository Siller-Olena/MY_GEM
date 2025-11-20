# my_gem.gemspec

Gem::Specification.new do |spec|
  spec.name          = 'my_gem'
  spec.version       = '0.1.0'
  spec.authors       = ['Olena Siller']
  spec.email         = ['olena.siller@karazin.ua']
  spec.description   = 'A simple Ruby-Gem example'
  spec.summary       = 'Zusammenfassung deines Gems'
  spec.homepage      = 'https://mye-site.com'
  spec.license       = 'MIT'

  spec.files         = Dir['lib/**/*', 'README.md']
  spec.test_files    = Dir['spec/**/*']
  spec.required_ruby_version = '>= 2.5.0'

  spec.add_dependency 'rspec', '~> 3.0'
end
