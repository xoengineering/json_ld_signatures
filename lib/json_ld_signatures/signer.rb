require 'openssl'
require 'base64'

module JSONLDSignatures
  # Signs JSON-LD documents using RsaSignature2017.
  #
  # @example
  #   signed = JSONLDSignatures::Signer.sign(document, private_key: key, creator_uri: 'https://example.com/users/alice#main-key')
  module Signer
    IDENTITY_CONTEXT = 'https://w3id.org/identity/v1'.freeze
    SECURITY_CONTEXT = 'https://w3id.org/security/v1'.freeze
    SIGNATURE_TYPE   = 'RsaSignature2017'.freeze

    module_function

    # Sign a JSON-LD document with RsaSignature2017.
    #
    # @param document [Hash] the JSON-LD document to sign
    # @param private_key [OpenSSL::PKey::RSA] the RSA private key
    # @param creator_uri [String] the URI identifying the signing key
    # @return [Hash] the document with `signature` and updated `@context`
    # @raise [SigningError] if signing fails
    def sign document, private_key:, creator_uri:
      options = {
        'type'    => SIGNATURE_TYPE,
        'creator' => creator_uri,
        'created' => Time.now.utc.iso8601
      }

      options_hash  = Canonicalizer.hash(signing_options(options))
      document_hash = Canonicalizer.hash(document.reject { it == 'signature' })
      to_be_signed  = options_hash + document_hash

      signature_value = Base64.strict_encode64(
        private_key.sign(OpenSSL::Digest.new('SHA256'), to_be_signed)
      )

      document.merge(
        'signature' => options.merge('signatureValue' => signature_value),
        '@context'  => context_with_security(document)
      )
    rescue OpenSSL::PKey::PKeyError => e
      raise SigningError, "RSA signing failed: #{e.message}"
    end

    # Build the options hash for canonicalization (strip type/id/signatureValue, add @context).
    #
    # @param options [Hash]
    # @return [Hash]
    def signing_options options
      options
        .reject { %w[type id signatureValue].include? it }
        .merge('@context' => IDENTITY_CONTEXT)
    end

    # Ensure the document's @context includes the security vocabulary.
    #
    # @param document [Hash]
    # @return [String, Array] the updated @context
    def context_with_security document
      context = Array(document['@context'])
      context << SECURITY_CONTEXT unless context.include?(SECURITY_CONTEXT)
      context.size == 1 ? context.first : context
    end
  end
end
