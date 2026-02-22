RSpec.describe JSONLDSignatures::Verifier do
  let :private_key do
    OpenSSL::PKey::RSA.generate(2048)
  end

  let :public_key do
    private_key.public_key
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

  let :signed_document do
    JSONLDSignatures::Signer.sign(document, private_key: private_key, creator_uri: creator_uri)
  end

  describe '.verify' do
    it 'returns true for a valid signature' do
      expect(described_class.verify(signed_document, public_key: public_key)).to be true
    end

    it 'returns false when the document has been tampered with' do
      tampered = signed_document.merge('actor' => 'https://example.com/users/mallory')

      expect(described_class.verify(tampered, public_key: public_key)).to be false
    end

    it 'returns false when verified with the wrong key' do
      wrong_key = OpenSSL::PKey::RSA.generate(2048).public_key

      expect(described_class.verify(signed_document, public_key: wrong_key)).to be false
    end

    it 'returns false when the signatureValue has been modified' do
      tampered = signed_document.dup
      tampered['signature'] = tampered['signature'].merge('signatureValue' => Base64.strict_encode64('garbage'))

      expect(described_class.verify(tampered, public_key: public_key)).to be false
    end

    it 'raises VerificationError when document has no signature' do
      expect { described_class.verify(document, public_key: public_key) }
        .to raise_error(JSONLDSignatures::VerificationError, 'document has no signature')
    end

    it 'raises VerificationError for unsupported signature types' do
      doc = signed_document.dup
      doc['signature'] = doc['signature'].merge('type' => 'Ed25519Signature2018')

      expect { described_class.verify(doc, public_key: public_key) }
        .to raise_error(JSONLDSignatures::VerificationError, /unsupported type/)
    end

    it 'returns false when the creator has been changed in the signature' do
      tampered = signed_document.dup
      tampered['signature'] = tampered['signature'].merge('creator' => 'https://example.com/users/bob#main-key')

      expect(described_class.verify(tampered, public_key: public_key)).to be false
    end

    it 'returns false when the created timestamp has been changed' do
      tampered = signed_document.dup
      tampered['signature'] = tampered['signature'].merge('created' => '2000-01-01T00:00:00Z')

      expect(described_class.verify(tampered, public_key: public_key)).to be false
    end
  end
end
