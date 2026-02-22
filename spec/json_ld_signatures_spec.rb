RSpec.describe JSONLDSignatures do
  it 'has a version number' do
    expect(described_class::VERSION).not_to be_nil
  end

  it 'has a semver version' do
    expect(described_class::VERSION).to match(/\A\d+\.\d+\.\d+\z/)
  end

  describe '.sign' do
    it 'delegates to Signer.sign' do
      key = OpenSSL::PKey::RSA.generate(2048)
      doc = { '@context' => 'https://www.w3.org/ns/activitystreams', 'type' => 'Create' }

      signed = described_class.sign(doc, private_key: key, creator_uri: 'https://example.com/key')

      expect(signed).to include('signature')
    end
  end

  describe '.verify' do
    it 'delegates to Verifier.verify' do
      key = OpenSSL::PKey::RSA.generate(2048)
      doc = { '@context' => 'https://www.w3.org/ns/activitystreams', 'type' => 'Create' }
      signed = described_class.sign(doc, private_key: key, creator_uri: 'https://example.com/key')

      expect(described_class.verify(signed, public_key: key.public_key)).to be true
    end
  end
end
