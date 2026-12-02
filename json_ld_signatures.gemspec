require_relative 'lib/json_ld_signatures/version'

Gem::Specification.new do |spec|
  spec.name     = 'json_ld_signatures'
  spec.version  = JSONLDSignatures::VERSION
  spec.authors  = ['Shane Becker']
  spec.email    = ['veganstraightedge@gmail.com']
  spec.homepage = 'https://github.com/xoengineering/json_ld_signatures'

  spec.summary     = 'LD Signatures for JSON-LD documents'
  spec.description = <<~DESCRIPTION
    Sign and verify JSON-LD documents using Linked Data Signatures (RsaSignature2017).
    Used for ActivityPub inbox forwarding in the Fediverse.
    Handles RDF canonicalization (URDNA2015) and RSA-SHA256 signing/verification.
  DESCRIPTION

  spec.license = 'MIT'

  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['changelog_uri']   = "#{spec.homepage}/blob/main/CHANGELOG.md"

  spec.metadata['rubygems_mfa_required'] = 'true'
  spec.required_ruby_version             = '>= 4.0.0'

  spec.files = Dir.glob(
    %w[
      lib/**/*.rb
      CHANGELOG.md
      LICENSE.md
      README.md
    ]
  ).reject { File.directory? it }

  spec.bindir        = 'exe'
  spec.executables   = spec.files.grep(%r{\Aexe/}) { File.basename it }
  spec.require_paths = ['lib']

  # Runtime dependencies
  spec.add_dependency 'base64',            '~> 0.3'
  spec.add_dependency 'json-ld',           '~> 3.3'
  spec.add_dependency 'json-ld-preloaded', '~> 3.3'
  spec.add_dependency 'rdf-normalize',     '~> 0.7'
end
