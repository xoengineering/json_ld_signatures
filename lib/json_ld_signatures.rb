require_relative 'json_ld_signatures/version'
require_relative 'json_ld_signatures/errors'
require_relative 'json_ld_signatures/context_loader'
require_relative 'json_ld_signatures/canonicalizer'
require_relative 'json_ld_signatures/signer'
require_relative 'json_ld_signatures/verifier'

module JSONLDSignatures
  class << self
    # Sign a JSON-LD document with RsaSignature2017.
    #
    # @param document [Hash] the JSON-LD document to sign
    # @param private_key [OpenSSL::PKey::RSA] the RSA private key
    # @param creator_uri [String] the URI identifying the signing key
    # @return [Hash] the document with `signature` and updated `@context`
    def sign document, private_key:, creator_uri:
      Signer.sign(document, private_key: private_key, creator_uri: creator_uri)
    end

    # Verify the LD Signature on a JSON-LD document.
    #
    # @param document [Hash] a signed JSON-LD document
    # @param public_key [OpenSSL::PKey::RSA] the RSA public key of the signer
    # @return [Boolean] true if the signature is valid
    def verify document, public_key:
      Verifier.verify(document, public_key: public_key)
    end
  end
end
