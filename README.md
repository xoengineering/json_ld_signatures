# JSONLDSignatures

Sign and verify JSON-LD documents using Linked Data Signatures (RsaSignature2017).
Used for ActivityPub inbox forwarding in the Fediverse.

## Installation

```ruby
gem 'json_ld_signatures'
```

## Usage

### Signing

```ruby
require 'json_ld_signatures'
require 'openssl'

private_key = OpenSSL::PKey::RSA.generate(2048)

document = {
  '@context' => 'https://www.w3.org/ns/activitystreams',
  'type'     => 'Create',
  'actor'    => 'https://example.com/users/alice',
  'object'   => { 'type' => 'Note', 'content' => 'Hello!' }
}

signed = JSONLDSignatures.sign(
  document,
  private_key: private_key,
  creator_uri: 'https://example.com/users/alice#main-key'
)
```

### Verification

```ruby
public_key = private_key.public_key

JSONLDSignatures.verify(signed, public_key: public_key)
# => true
```

### Canonicalization

```ruby
nquads = JSONLDSignatures::Canonicalizer.canonicalize(document)
digest = JSONLDSignatures::Canonicalizer.hash(document)
```

## How it works

Implements the RsaSignature2017 Linked Data Signature algorithm:

1. Canonicalize the signature options and document separately using URDNA2015
2. SHA256-hash each canonical form
3. Concatenate the two hashes
4. Sign (or verify) with RSA-SHA256

JSON-LD contexts for `https://w3id.org/security/v1` and `https://w3id.org/identity/v1`
are preloaded to avoid network fetches.
Common contexts like `https://www.w3.org/ns/activitystreams` are preloaded by
[json-ld-preloaded](https://github.com/ruby-rdf/json-ld-preloaded).

## Development

```sh
bundle install
bundle exec rspec
bundle exec rubocop
```

## License

[MIT](LICENSE.md)
