require 'json/ld'
require 'rdf/normalize'
require 'digest'

module JSONLDSignatures
  # Canonicalizes JSON-LD documents using URDNA2015 (RDF Dataset Normalization).
  #
  # @example
  #   nquads = JSONLDSignatures::Canonicalizer.canonicalize(json_hash)
  #   digest = JSONLDSignatures::Canonicalizer.hash(json_hash)
  module Canonicalizer
    module_function

    # Canonicalize a JSON-LD hash to normalized N-Quads (URDNA2015).
    #
    # @param json [Hash] a JSON-LD document as a Ruby hash
    # @return [String] canonical N-Quads string
    # @raise [CanonicalizationError] if canonicalization fails
    def canonicalize json
      graph = RDF::Graph.new << JSON::LD::API.toRdf(json)
      graph.dump(:normalize)
    rescue JSON::LD::JsonLdError => e
      raise CanonicalizationError, "JSON-LD processing failed: #{e.message}"
    end

    # Canonicalize and SHA256-hash a JSON-LD hash.
    #
    # @param json [Hash] a JSON-LD document as a Ruby hash
    # @return [String] hex-encoded SHA256 digest of the canonical form
    def hash json
      Digest::SHA256.hexdigest(canonicalize(json))
    end
  end
end
