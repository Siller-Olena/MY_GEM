# spec/my_gem_spec.rb

require 'my_gem'

describe MyGem do
  it 'should return true for some_method' do
    gem_instance = MyGem.new
    expect(gem_instance.some_method).to eq(true)
  end
end
