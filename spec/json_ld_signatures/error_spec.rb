RSpec.describe JSONLDSignatures::Error do
  it 'inherits from StandardError' do
    expect(described_class).to be < StandardError
  end

  describe JSONLDSignatures::VerificationError do
    it 'inherits from JSONLDSignatures::Error' do
      expect(described_class).to be < JSONLDSignatures::Error
    end
  end

  describe JSONLDSignatures::SigningError do
    it 'inherits from JSONLDSignatures::Error' do
      expect(described_class).to be < JSONLDSignatures::Error
    end
  end

  describe JSONLDSignatures::CanonicalizationError do
    it 'inherits from JSONLDSignatures::Error' do
      expect(described_class).to be < JSONLDSignatures::Error
    end
  end
end
