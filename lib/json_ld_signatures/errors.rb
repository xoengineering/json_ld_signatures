module JSONLDSignatures
  # Base error class for all JSONLDSignatures errors
  class Error < StandardError; end

  # Raised when signature verification fails
  class VerificationError < Error; end

  # Raised when document signing fails
  class SigningError < Error; end

  # Raised when canonicalization fails
  class CanonicalizationError < Error; end
end
