RSpec.describe JSONLDSignatures::Signer do
  let :private_key do
    OpenSSL::PKey::RSA.generate(2048)
  end

  let :creator_uri do
    'https://example.com/users/alice#main-key'
  end

  let :document do
    {
      '@context' => 'https://www.w3.org/ns/activitystreams',
      'type'     => 'Create',
      'actor'    => 'https://example.com/users/alice',
      'object'   => {
        'type'    => 'Note',
        'content' => 'Hello, Fediverse!'
      }
    }
  end

  describe '.sign' do
    it 'returns a hash with a signature block' do
      signed = described_class.sign(document, private_key: private_key, creator_uri: creator_uri)

      expect(signed).to include('signature')
      expect(signed['signature']).to include('type', 'creator', 'created', 'signatureValue')
    end

    it 'sets signature type to RsaSignature2017' do
      signed = described_class.sign(document, private_key: private_key, creator_uri: creator_uri)

      expect(signed['signature']['type']).to eq('RsaSignature2017')
    end

    it 'sets creator to the provided URI' do
      signed = described_class.sign(document, private_key: private_key, creator_uri: creator_uri)

      expect(signed['signature']['creator']).to eq(creator_uri)
    end

    it 'sets created to an ISO 8601 timestamp' do
      signed = described_class.sign(document, private_key: private_key, creator_uri: creator_uri)

      expect(signed['signature']['created']).to match(/\A\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z\z/)
    end

    it 'produces a Base64-encoded signatureValue' do
      signed = described_class.sign(document, private_key: private_key, creator_uri: creator_uri)

      expect { Base64.strict_decode64(signed['signature']['signatureValue']) }.not_to raise_error
    end

    it 'adds security context to @context' do
      signed = described_class.sign(document, private_key: private_key, creator_uri: creator_uri)

      context = Array(signed['@context'])
      expect(context).to include('https://w3id.org/security/v1')
    end

    it 'does not duplicate security context if already present' do
      doc_with_security = document.merge(
        '@context' => ['https://www.w3.org/ns/activitystreams', 'https://w3id.org/security/v1']
      )

      signed = described_class.sign(doc_with_security, private_key: private_key, creator_uri: creator_uri)

      expect(Array(signed['@context']).count('https://w3id.org/security/v1')).to eq(1)
    end

    it 'preserves the original document content' do
      signed = described_class.sign(document, private_key: private_key, creator_uri: creator_uri)

      expect(signed['type']).to eq('Create')
      expect(signed['actor']).to eq('https://example.com/users/alice')
      expect(signed['object']['content']).to eq('Hello, Fediverse!')
    end

    it 'does not mutate the original document' do
      original = document.dup
      described_class.sign(document, private_key: private_key, creator_uri: creator_uri)

      expect(document).to eq(original)
    end

    it 'produces a verifiable signature' do
      signed = described_class.sign(document, private_key: private_key, creator_uri: creator_uri)

      options = signed['signature'].reject { %w[type id signatureValue].include? it }
      options['@context'] = 'https://w3id.org/identity/v1'

      options_hash  = JSONLDSignatures::Canonicalizer.hash(options)
      document_hash = JSONLDSignatures::Canonicalizer.hash(signed.reject { it == 'signature' })
      to_be_verified = options_hash + document_hash

      signature_bytes = Base64.strict_decode64(signed['signature']['signatureValue'])
      public_key = private_key.public_key

      expect(public_key.verify(OpenSSL::Digest.new('SHA256'), signature_bytes, to_be_verified)).to be true
    end
  end
end
