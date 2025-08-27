import gleam/dynamic/decode
import gleam/json

pub const context_name = "wibble-context"

pub type ParentProvidedContext {
  ParentProvidedContext(wibble: String, wobble: Int)
}

pub fn parent_provided_context_to_json(
  parent_provided_context: ParentProvidedContext,
) -> json.Json {
  let ParentProvidedContext(wibble:, wobble:) = parent_provided_context
  json.object([
    #("wibble", json.string(wibble)),
    #("wobble", json.int(wobble)),
  ])
}

pub fn parent_provided_context_decoder() -> decode.Decoder(
  ParentProvidedContext,
) {
  use wibble <- decode.field("wibble", decode.string)
  use wobble <- decode.field("wobble", decode.int)
  decode.success(ParentProvidedContext(wibble:, wobble:))
}
