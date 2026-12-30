# Scalar

This library provides convenient access to the Scalar REST API from Ruby.

The full API of this library can be found in [api.md](./api.md).

<br />

## Contents

- [Installation](#installation)
- [Usage](#usage)
- [API Reference](./api.md)
- [Authentication](#authentication)
- [Enums](#enums)
- [Errors](#errors)
- [Client Options](#client-options)
- [Request Options](#request-options)
- [Retries and Timeouts](#retries-and-timeouts)
- [Raw responses](#raw-responses)
- [Undocumented requests](#undocumented-requests)
- [Helpers](#helpers)
- [Requirements](#requirements)

<br />

## Installation

Add the gem to your application's `Gemfile`:

```ruby
gem "scalar_api_ruby", "~> 0.3.0" # x-release-please-version
```

Or install it directly:

```sh
gem install scalar_api_ruby
```

<br />

## Usage

```ruby
require "scalar_api_ruby"

client = Scalar::Client.new(
  bearer_auth: ENV["BEARER_AUTH"], # defaults to the BEARER_AUTH env var
)

response = client.registry.list_all_api_documents

puts response.inspect
```

The examples in the following sections assume a `client` configured as shown above.

See the [API reference](./api.md) for every available operation.

<br />

## Authentication

Pass credentials to the generated client constructor. Environment variables are read automatically when supported by the target runtime.

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `bearer_auth` | `String \| Proc \| nil` | - | Credential for the BearerAuth authentication scheme. Defaults to BEARER_AUTH. |
| `o_auth2` | `String \| Proc \| nil` | - | Authorization code with PKCE (S256), for apps acting on behalf of a Scalar user. Each scope implies the weaker ones. Defaults to SCALAR_OAUTH_TOKEN. |

Declared schemes:

- `BearerAuth` bearer token
- `OAuth2` OAuth2/OpenID Connect

<br />

## Enums

Each enum is a module whose constants name its values, and whose `values` lists them. A string value reads back as a `Symbol`; integer, float and boolean values read back as themselves. For example, `Scalar::Models::ManagedDocVersion::EmbedStatus::COMPLETE` is `:complete`, and `Scalar::Models::ManagedDocVersion::EmbedStatus.values` lists every value. Pass either the constant or the bare value. A value the module does not list is passed through as given rather than rejected, so a value the API adds later still reads back.

<br />

## Errors

Non-success responses throw generated API errors. Error objects expose status, headers, response body, and request metadata where the target runtime supports it.

```ruby
begin
  response = client.registry.list_all_api_documents

  puts response.inspect
rescue Scalar::Errors::APIError => error
  puts "#{error.status}: #{error.message}"
  puts error.request_id if error.request_id
  puts error.problem_details if error.problem_details
  raise
end
```

Documented error statuses: `400`, `401`, `403`, `404`, `422`, `500`.

<br />

## Client Options

Configure the generated client by setting any of these options when you create it.

```ruby
require "scalar_api_ruby"

client = Scalar::Client.new(
  timeout: 60.0,
  max_retries: 2,
)
```

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `bearer_auth` | `String \| Proc \| nil` | `ENV["BEARER_AUTH"]` | Credential for the BearerAuth authentication scheme. |
| `o_auth2` | `String \| Proc \| nil` | `ENV["SCALAR_OAUTH_TOKEN"]` | Authorization code with PKCE (S256), for apps acting on behalf of a Scalar user. Each scope implies the weaker ones. |
| `base_url` | `String \| nil` | `ENV["SCALAR_BASE_URL"]` | Override the default API base URL. |
| `max_retries` | `Integer` | `2` | Max number of retries to attempt after a failed retryable request. |
| `timeout` | `Float` | `60.0` | Seconds to wait for a response before timing out. |
| `initial_retry_delay` | `Float` | `0.5` | Base delay, in seconds, for retry backoff: the wait grows with the square of the retry count, so the first retry is sent right away. |
| `max_retry_delay` | `Float` | `8.0` | Upper bound, in seconds, on the delay between retries. |

<br />

## Request Options

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `idempotency_key` | `String` | - | Idempotency key for one request. This SDK configures no idempotency header, so it is not sent. |
| `extra_query` | `Hash` | - | Additional query parameters for one request. |
| `extra_headers` | `Hash` | - | Additional headers for one request. |
| `extra_body` | `Hash` | - | Additional body fields for one request. |
| `max_retries` | `Integer` | - | Override retry count for one request. |
| `timeout` | `Float` | - | Override timeout for one request. |

<br />

## Retries and Timeouts

Generated clients support request timeouts and retry temporary failures such as network errors, 408, 409, 429, and 5xx responses. Retry delays honor `Retry-After` headers when present. Tune the retry and timeout client options shown above, or override them per request.

<br />

## Raw responses

To reach the HTTP response itself, call a method through `client.with_raw_response`, or through the `with_raw_response` of the resource it belongs to. It takes the same arguments as the ordinary method and returns a `Scalar::Internal::RawResponse` carrying the `status`, the `headers` the server sent, keyed by lowercase name, and the `url` the response came from, after any redirect. That `url` is the URL as sent, so a credential carried in the query string or the base URL is in it; the response's `inspect` masks it. Call `parse` on it for the value the ordinary method returns: a model, a page, a stream, or `nil`. The value is built once; later calls return the same object. For a streaming method, call `parse` and read the stream to the end or `close` it: until then the response holds its connection open.

```ruby
response = client.with_raw_response.registry.list_all_api_documents

puts response.status
puts response.url
puts response.headers["content-type"]

result = response.parse

# The same call through the resource's own proxy:
response = client.registry.with_raw_response.list_all_api_documents
```

<br />

## Undocumented requests

Every generated method takes `request_options:` with `extra_query`, `extra_headers` and `extra_body`, which add query parameters, headers and body properties the document does not describe. For an endpoint the SDK has no method for, call `client.request` with the HTTP method and a path relative to the base URL, written without a leading `/`, which would resolve it from the host root instead:

```ruby
result = client.request(
  method: :post,
  path: "undocumented/endpoint",
  query: {"dry_run" => "true"},
  body: {name: "value"}
)

puts result.inspect
```

The request goes through the client’s authentication, retries and timeouts like any generated method, and the decoded JSON body comes back as plain hashes and arrays. The `rbi/` and `sig/` signatures do not describe this call, so in a file Sorbet or Steep checks, call it through `T.unsafe(client)` or an untyped binding.

<br />

## Helpers

- Every model is a `BaseModel`: pass a plain hash or a model instance, and read decoded values back as attributes.
- The gem ships `rbi/` and `sig/` trees, so Sorbet and Steep type-check calls into the SDK.

<br />

## Requirements

- Ruby >= 3.2

Powered by Scalar.
