RSpec.describe JSONLDSignatures::Canonicalizer do
  describe '.canonicalize' do
    it 'returns normalized N-Quads for a simple JSON-LD document' do
      doc = {
        '@context' => 'https://w3id.org/security/v1',
        'creator'  => 'https://example.com/users/alice#main-key',
        'created'  => '2024-01-01T00:00:00Z'
      }

      result = described_class.canonicalize(doc)

      expect(result).to be_a(String)
      expect(result).not_to be_empty
      expect(result).to include('http://purl.org/dc/terms/creator')
      expect(result).to include('https://example.com/users/alice#main-key')
    end

    it 'produces identical output for identical input' do
      doc = {
        '@context' => 'https://w3id.org/security/v1',
        'creator'  => 'https://example.com/users/alice#main-key',
        'created'  => '2024-01-01T00:00:00Z'
      }

      expect(described_class.canonicalize(doc)).to eq(described_class.canonicalize(doc.dup))
    end

    it 'produces different output for different input' do
      doc_a = {
        '@context' => 'https://w3id.org/security/v1',
        'creator'  => 'https://example.com/users/alice#main-key',
        'created'  => '2024-01-01T00:00:00Z'
      }
      doc_b = {
        '@context' => 'https://w3id.org/security/v1',
        'creator'  => 'https://example.com/users/bob#main-key',
        'created'  => '2024-01-01T00:00:00Z'
      }

      expect(described_class.canonicalize(doc_a)).not_to eq(described_class.canonicalize(doc_b))
    end

    it 'works with the identity/v1 context' do
      doc = {
        '@context' => 'https://w3id.org/identity/v1',
        'creator'  => 'https://example.com/users/alice#main-key',
        'created'  => '2024-06-15T12:00:00Z'
      }

      result = described_class.canonicalize(doc)

      expect(result).to include('http://purl.org/dc/terms/creator')
    end

    it 'works with the ActivityStreams context' do
      doc = {
        '@context' => 'https://www.w3.org/ns/activitystreams',
        'type'     => 'Note',
        'content'  => 'Hello!'
      }

      result = described_class.canonicalize(doc)

      expect(result).to include('https://www.w3.org/ns/activitystreams#content')
    end

    it 'preloads the ActivityStreams context instead of fetching it' do
      expect(JSON::LD::Context::PRELOADED).to have_key('https://www.w3.org/ns/activitystreams')
    end

    it 'raises CanonicalizationError for unknown contexts' do
      doc = {
        '@context' => 'https://example.com/unknown-context',
        'foo'      => 'bar'
      }

      expect { described_class.canonicalize(doc) }.to raise_error(JSONLDSignatures::CanonicalizationError)
    end
  end

  describe '.hash' do
    it 'returns a hex-encoded SHA256 digest' do
      doc = {
        '@context' => 'https://w3id.org/security/v1',
        'creator'  => 'https://example.com/users/alice#main-key',
        'created'  => '2024-01-01T00:00:00Z'
      }

      result = described_class.hash(doc)

      expect(result).to match(/\A[0-9a-f]{64}\z/)
    end

    it 'produces identical digests for identical input' do
      doc = {
        '@context' => 'https://w3id.org/security/v1',
        'creator'  => 'https://example.com/users/alice#main-key',
        'created'  => '2024-01-01T00:00:00Z'
      }

      expect(described_class.hash(doc)).to eq(described_class.hash(doc.dup))
    end

    it 'produces different digests for different input' do
      doc_a = {
        '@context' => 'https://w3id.org/security/v1',
        'creator'  => 'https://example.com/users/alice#main-key',
        'created'  => '2024-01-01T00:00:00Z'
      }
      doc_b = {
        '@context' => 'https://w3id.org/security/v1',
        'creator'  => 'https://example.com/users/bob#main-key',
        'created'  => '2024-01-01T00:00:00Z'
      }

      expect(described_class.hash(doc_a)).not_to eq(described_class.hash(doc_b))
    end
  end
end
