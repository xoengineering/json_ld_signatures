require 'json/ld'
require 'json/ld/preloaded'

module JSONLDSignatures
  # Preloads W3C security and identity JSON-LD contexts into the json-ld gem's
  # context cache. This avoids network fetches during canonicalization.
  #
  # Common contexts (ActivityStreams, schema.org, etc.) are preloaded by the
  # json-ld-preloaded gem.
  #
  # Contexts are registered for both http:// and https:// variants.
  module ContextLoader
    SECURITY_V1_URL = 'https://w3id.org/security/v1'.freeze
    IDENTITY_V1_URL = 'https://w3id.org/identity/v1'.freeze

    module_function

    def preload!
      preload_security_v1!
      preload_identity_v1!
    end

    def preload_security_v1!
      td = JSON::LD::Context::TermDefinition

      JSON::LD::Context.add_preloaded('http://w3id.org/security/v1') do
        JSON::LD::Context.new(
          processingMode: 'json-ld-1.0',
          term_definitions: security_v1_terms(td)
        )
      end

      JSON::LD::Context.alias_preloaded('https://w3id.org/security/v1', 'http://w3id.org/security/v1')
    end

    def preload_identity_v1!
      td = JSON::LD::Context::TermDefinition

      JSON::LD::Context.add_preloaded('http://w3id.org/identity/v1') do
        JSON::LD::Context.new(
          term_definitions: identity_v1_terms(td)
        )
      end

      JSON::LD::Context.alias_preloaded('https://w3id.org/identity/v1', 'http://w3id.org/identity/v1')
    end

    def security_v1_terms td # rubocop:disable Naming/MethodParameterName
      {
        'id'                        => td.new('id', id: '@id', simple: true),
        'type'                      => td.new('type', id: '@type', simple: true),
        'dc'                        => td.new('dc', id: 'http://purl.org/dc/terms/', simple: true, prefix: true),
        'sec'                       => td.new('sec', id: 'https://w3id.org/security#', simple: true, prefix: true),
        'xsd'                       => td.new('xsd', id: 'http://www.w3.org/2001/XMLSchema#', simple: true, prefix: true),
        'CryptographicKey'          => td.new('CryptographicKey', id: 'https://w3id.org/security#Key', simple: true),
        'EcdsaKoblitzSignature2016' => td.new('EcdsaKoblitzSignature2016',
                                              id: 'https://w3id.org/security#EcdsaKoblitzSignature2016', simple: true),
        'EncryptedMessage'          => td.new('EncryptedMessage', id: 'https://w3id.org/security#EncryptedMessage', simple: true),
        'GraphSignature2012'        => td.new('GraphSignature2012', id: 'https://w3id.org/security#GraphSignature2012', simple: true),
        'LinkedDataSignature2015'   => td.new('LinkedDataSignature2015',
                                              id: 'https://w3id.org/security#LinkedDataSignature2015', simple: true),
        'LinkedDataSignature2016'   => td.new('LinkedDataSignature2016',
                                              id: 'https://w3id.org/security#LinkedDataSignature2016', simple: true),
        'authenticationTag'         => td.new('authenticationTag', id: 'https://w3id.org/security#authenticationTag', simple: true),
        'canonicalizationAlgorithm' => td.new('canonicalizationAlgorithm',
                                              id: 'https://w3id.org/security#canonicalizationAlgorithm', simple: true),
        'cipherAlgorithm'           => td.new('cipherAlgorithm', id: 'https://w3id.org/security#cipherAlgorithm', simple: true),
        'cipherData'                => td.new('cipherData', id: 'https://w3id.org/security#cipherData', simple: true),
        'cipherKey'                 => td.new('cipherKey', id: 'https://w3id.org/security#cipherKey', simple: true),
        'created'                   => td.new('created',
                                              id: 'http://purl.org/dc/terms/created',
                                              type_mapping: 'http://www.w3.org/2001/XMLSchema#dateTime'),
        'creator'                   => td.new('creator', id: 'http://purl.org/dc/terms/creator', type_mapping: '@id'),
        'digestAlgorithm'           => td.new('digestAlgorithm', id: 'https://w3id.org/security#digestAlgorithm', simple: true),
        'digestValue'               => td.new('digestValue', id: 'https://w3id.org/security#digestValue', simple: true),
        'domain'                    => td.new('domain', id: 'https://w3id.org/security#domain', simple: true),
        'encryptionKey'             => td.new('encryptionKey', id: 'https://w3id.org/security#encryptionKey', simple: true),
        'expiration'                => td.new('expiration',
                                              id: 'https://w3id.org/security#expiration',
                                              type_mapping: 'http://www.w3.org/2001/XMLSchema#dateTime'),
        'expires'                   => td.new('expires',
                                              id: 'https://w3id.org/security#expiration',
                                              type_mapping: 'http://www.w3.org/2001/XMLSchema#dateTime'),
        'initializationVector'      => td.new('initializationVector',
                                              id: 'https://w3id.org/security#initializationVector', simple: true),
        'iterationCount'            => td.new('iterationCount', id: 'https://w3id.org/security#iterationCount', simple: true),
        'nonce'                     => td.new('nonce', id: 'https://w3id.org/security#nonce', simple: true),
        'normalizationAlgorithm'    => td.new('normalizationAlgorithm',
                                              id: 'https://w3id.org/security#normalizationAlgorithm', simple: true),
        'owner'                     => td.new('owner', id: 'https://w3id.org/security#owner', type_mapping: '@id'),
        'password'                  => td.new('password', id: 'https://w3id.org/security#password', simple: true),
        'privateKey'                => td.new('privateKey', id: 'https://w3id.org/security#privateKey', type_mapping: '@id'),
        'privateKeyPem'             => td.new('privateKeyPem', id: 'https://w3id.org/security#privateKeyPem', simple: true),
        'publicKey'                 => td.new('publicKey', id: 'https://w3id.org/security#publicKey', type_mapping: '@id'),
        'publicKeyPem'              => td.new('publicKeyPem', id: 'https://w3id.org/security#publicKeyPem', simple: true),
        'publicKeyService'          => td.new('publicKeyService',
                                              id: 'https://w3id.org/security#publicKeyService', type_mapping: '@id'),
        'revoked'                   => td.new('revoked',
                                              id: 'https://w3id.org/security#revoked',
                                              type_mapping: 'http://www.w3.org/2001/XMLSchema#dateTime'),
        'salt'                      => td.new('salt', id: 'https://w3id.org/security#salt', simple: true),
        'signature'                 => td.new('signature', id: 'https://w3id.org/security#signature', simple: true),
        'signatureAlgorithm'        => td.new('signatureAlgorithm',
                                              id: 'https://w3id.org/security#signingAlgorithm', simple: true),
        'signatureValue'            => td.new('signatureValue', id: 'https://w3id.org/security#signatureValue', simple: true)
      }
    end

    def identity_v1_terms td # rubocop:disable Naming/MethodParameterName
      {
        'id'                         => td.new('id', id: '@id', simple: true),
        'type'                       => td.new('type', id: '@type', simple: true),
        'cred'                       => td.new('cred', id: 'https://w3id.org/credentials#', simple: true, prefix: true),
        'dc'                         => td.new('dc', id: 'http://purl.org/dc/terms/', simple: true, prefix: true),
        'identity'                   => td.new('identity', id: 'https://w3id.org/identity#', simple: true, prefix: true),
        'perm'                       => td.new('perm', id: 'https://w3id.org/permissions#', simple: true, prefix: true),
        'ps'                         => td.new('ps', id: 'https://w3id.org/payswarm#', simple: true, prefix: true),
        'rdf'                        => td.new('rdf', id: 'http://www.w3.org/1999/02/22-rdf-syntax-ns#', simple: true, prefix: true),
        'rdfs'                       => td.new('rdfs', id: 'http://www.w3.org/2000/01/rdf-schema#', simple: true, prefix: true),
        'schema'                     => td.new('schema', id: 'http://schema.org/', simple: true, prefix: true),
        'sec'                        => td.new('sec', id: 'https://w3id.org/security#', simple: true, prefix: true),
        'xsd'                        => td.new('xsd', id: 'http://www.w3.org/2001/XMLSchema#', simple: true, prefix: true),
        'Credential'                 => td.new('Credential', id: 'https://w3id.org/credentials#Credential', simple: true),
        'CryptographicKey'           => td.new('CryptographicKey', id: 'https://w3id.org/security#Key', simple: true),
        'CryptographicKeyCredential' => td.new('CryptographicKeyCredential',
                                               id: 'https://w3id.org/credentials#CryptographicKeyCredential', simple: true),
        'EncryptedMessage'           => td.new('EncryptedMessage', id: 'https://w3id.org/security#EncryptedMessage', simple: true),
        'GraphSignature2012'         => td.new('GraphSignature2012',
                                               id: 'https://w3id.org/security#GraphSignature2012', simple: true),
        'Group'                      => td.new('Group', id: 'https://www.w3.org/ns/activitystreams#Group', simple: true),
        'Identity'                   => td.new('Identity', id: 'https://w3id.org/identity#Identity', simple: true),
        'LinkedDataSignature2015'    => td.new('LinkedDataSignature2015',
                                               id: 'https://w3id.org/security#LinkedDataSignature2015', simple: true),
        'Organization'               => td.new('Organization', id: 'http://schema.org/Organization', simple: true),
        'Person'                     => td.new('Person', id: 'http://schema.org/Person', simple: true),
        'PostalAddress'              => td.new('PostalAddress', id: 'http://schema.org/PostalAddress', simple: true),
        'about'                      => td.new('about', id: 'http://schema.org/about', type_mapping: '@id'),
        'accessControl'              => td.new('accessControl',
                                               id: 'https://w3id.org/permissions#accessControl', type_mapping: '@id'),
        'address'                    => td.new('address', id: 'http://schema.org/address', type_mapping: '@id'),
        'addressCountry'             => td.new('addressCountry', id: 'http://schema.org/addressCountry', simple: true),
        'addressLocality'            => td.new('addressLocality', id: 'http://schema.org/addressLocality', simple: true),
        'addressRegion'              => td.new('addressRegion', id: 'http://schema.org/addressRegion', simple: true),
        'cipherAlgorithm'            => td.new('cipherAlgorithm', id: 'https://w3id.org/security#cipherAlgorithm', simple: true),
        'cipherData'                 => td.new('cipherData', id: 'https://w3id.org/security#cipherData', simple: true),
        'cipherKey'                  => td.new('cipherKey', id: 'https://w3id.org/security#cipherKey', simple: true),
        'claim'                      => td.new('claim', id: 'https://w3id.org/credentials#claim', type_mapping: '@id'),
        'comment'                    => td.new('comment', id: 'http://www.w3.org/2000/01/rdf-schema#comment', simple: true),
        'created'                    => td.new('created',
                                               id: 'http://purl.org/dc/terms/created',
                                               type_mapping: 'http://www.w3.org/2001/XMLSchema#dateTime'),
        'creator'                    => td.new('creator', id: 'http://purl.org/dc/terms/creator', type_mapping: '@id'),
        'credential'                 => td.new('credential', id: 'https://w3id.org/credentials#credential', type_mapping: '@id'),
        'description'                => td.new('description', id: 'http://schema.org/description', simple: true),
        'digestAlgorithm'            => td.new('digestAlgorithm', id: 'https://w3id.org/security#digestAlgorithm', simple: true),
        'digestValue'                => td.new('digestValue', id: 'https://w3id.org/security#digestValue', simple: true),
        'domain'                     => td.new('domain', id: 'https://w3id.org/security#domain', simple: true),
        'email'                      => td.new('email', id: 'http://schema.org/email', simple: true),
        'expires'                    => td.new('expires',
                                               id: 'https://w3id.org/security#expiration',
                                               type_mapping: 'http://www.w3.org/2001/XMLSchema#dateTime'),
        'familyName'                 => td.new('familyName', id: 'http://schema.org/familyName', simple: true),
        'givenName'                  => td.new('givenName', id: 'http://schema.org/givenName', simple: true),
        'identityService'            => td.new('identityService',
                                               id: 'https://w3id.org/identity#identityService', type_mapping: '@id'),
        'idp'                        => td.new('idp', id: 'https://w3id.org/identity#idp', type_mapping: '@id'),
        'image'                      => td.new('image', id: 'http://schema.org/image', type_mapping: '@id'),
        'initializationVector'       => td.new('initializationVector',
                                               id: 'https://w3id.org/security#initializationVector', simple: true),
        'issued'                     => td.new('issued',
                                               id: 'https://w3id.org/credentials#issued',
                                               type_mapping: 'http://www.w3.org/2001/XMLSchema#dateTime'),
        'issuer'                     => td.new('issuer', id: 'https://w3id.org/credentials#issuer', type_mapping: '@id'),
        'label'                      => td.new('label', id: 'http://www.w3.org/2000/01/rdf-schema#label', simple: true),
        'member'                     => td.new('member', id: 'http://schema.org/member', type_mapping: '@id'),
        'memberOf'                   => td.new('memberOf', id: 'http://schema.org/memberOf', type_mapping: '@id'),
        'name'                       => td.new('name', id: 'http://schema.org/name', simple: true),
        'nonce'                      => td.new('nonce', id: 'https://w3id.org/security#nonce', simple: true),
        'normalizationAlgorithm'     => td.new('normalizationAlgorithm',
                                               id: 'https://w3id.org/security#normalizationAlgorithm', simple: true),
        'owner'                      => td.new('owner', id: 'https://w3id.org/security#owner', type_mapping: '@id'),
        'password'                   => td.new('password', id: 'https://w3id.org/security#password', simple: true),
        'paymentProcessor'           => td.new('paymentProcessor', id: 'https://w3id.org/payswarm#processor', simple: true),
        'postalCode'                 => td.new('postalCode', id: 'http://schema.org/postalCode', simple: true),
        'preferences'                => td.new('preferences', id: 'https://w3id.org/payswarm#preferences', type_mapping: '@vocab'),
        'privateKey'                 => td.new('privateKey', id: 'https://w3id.org/security#privateKey', type_mapping: '@id'),
        'privateKeyPem'              => td.new('privateKeyPem', id: 'https://w3id.org/security#privateKeyPem', simple: true),
        'publicKey'                  => td.new('publicKey', id: 'https://w3id.org/security#publicKey', type_mapping: '@id'),
        'publicKeyPem'               => td.new('publicKeyPem', id: 'https://w3id.org/security#publicKeyPem', simple: true),
        'publicKeyService'           => td.new('publicKeyService',
                                               id: 'https://w3id.org/security#publicKeyService', type_mapping: '@id'),
        'recipient'                  => td.new('recipient', id: 'https://w3id.org/credentials#recipient', type_mapping: '@id'),
        'revoked'                    => td.new('revoked',
                                               id: 'https://w3id.org/security#revoked',
                                               type_mapping: 'http://www.w3.org/2001/XMLSchema#dateTime'),
        'signature'                  => td.new('signature', id: 'https://w3id.org/security#signature', simple: true),
        'signatureAlgorithm'         => td.new('signatureAlgorithm',
                                               id: 'https://w3id.org/security#signatureAlgorithm', simple: true),
        'signatureValue'             => td.new('signatureValue', id: 'https://w3id.org/security#signatureValue', simple: true),
        'streetAddress'              => td.new('streetAddress', id: 'http://schema.org/streetAddress', simple: true),
        'title'                      => td.new('title', id: 'http://purl.org/dc/terms/title', simple: true),
        'url'                        => td.new('url', id: 'http://schema.org/url', type_mapping: '@id'),
        'writePermission'            => td.new('writePermission',
                                               id: 'https://w3id.org/permissions#writePermission', type_mapping: '@id')
      }
    end
  end
end

# Preload contexts on require
JSONLDSignatures::ContextLoader.preload!
