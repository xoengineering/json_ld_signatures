RSpec.describe JSONLDSignatures do
  it 'has a version number' do
    expect(described_class::VERSION).not_to be_nil
  end

  it 'has a semver version' do
    expect(described_class::VERSION).to match(/\A\d+\.\d+\.\d+\z/)
  end
end
