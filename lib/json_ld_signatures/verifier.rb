require 'openssl'
require 'base64'

module JSONLDSignatures
  # Verifies JSON-LD document signatures (RsaSignature2017).
  #
  # @example
  #   JSONLDSignatures::Verifier.verify(signed_document, public_key: key) # => true
  module Verifier
    module_function

    # Verify the LD Signature on a JSON-LD document.
    #
    # @param document [Hash] a signed JSON-LD document
    # @param public_key [OpenSSL::PKey::RSA] the RSA public key of the signer
    # @return [Boolean] true if the signature is valid
    # @raise [VerificationError] if the document has no signature or the type is unsupported
    def verify document, public_key:
      signature = document['signature']
      raise VerificationError, 'document has no signature' unless signature.is_a?(Hash)
      raise VerificationError, "unsupported type: #{signature['type']}" unless signature['type'] == Signer::SIGNATURE_TYPE

      options_hash  = Canonicalizer.hash(Signer.signing_options(signature))
      document_hash = Canonicalizer.hash(document.reject { it == 'signature' })
      to_be_verified = options_hash + document_hash

      signature_bytes = Base64.decode64(signature['signatureValue'])
      public_key.verify(OpenSSL::Digest.new('SHA256'), signature_bytes, to_be_verified)
    rescue OpenSSL::PKey::PKeyError
      false
    end
  end
end
