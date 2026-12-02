# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this gem uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- Preload the ActivityStreams context (and other common contexts) via `json-ld-preloaded`,
  so ActivityPub documents canonicalize without network fetches.
  Also avoids a `json` 3.x incompatibility in `json-ld`'s remote context loader
  ([ruby-rdf/json-ld#68](https://github.com/ruby-rdf/json-ld/issues/68)).

## [0.1.0] - 2026-02-21

### Added

- RsaSignature2017 signing via `JSONLDSignatures::Signer`
- RsaSignature2017 verification via `JSONLDSignatures::Verifier`
- JSON-LD canonicalization (URDNA2015) via `JSONLDSignatures::Canonicalizer`
- Preloaded W3C security/v1 and identity/v1 JSON-LD contexts (no network fetches)
- Convenience API: `JSONLDSignatures.sign` and `JSONLDSignatures.verify`
