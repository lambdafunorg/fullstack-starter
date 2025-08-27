import gleam/dynamic/decode
import gleam/int
import lustre
import lustre/attribute
import lustre/component
import lustre/effect.{type Effect}
import lustre/element.{type Element}
import lustre/element/html
import shared/context

type Text =
  String

type Model {
  Model(current_scene: Text)
}

pub fn register() {
  let component =
    lustre.component(init, update, view, [
      component.on_context_change(context.context_name, {
        context.parent_provided_context_decoder()
        |> echo
        |> decode.map(ParentProvidedContextMsg)
      }),
    ])

  // The `register` function does not create an app directly, instead it registers
  // a Lustre app as a Custom Element with the name `"my-counter"`. The main app
  // can then render this component like any other HTML element.
  lustre.register(component, "context-component")
}

/// It's good practice to provide an `element` function that encapsulates the
/// underlying element construction: this way users don't have to remember the
/// exact name of the component.
///
pub fn element() -> Element(msg) {
  element.element(
    "context-component",
    [
      component.slot("slot-context-component"),
    ],
    [],
  )
}

fn init(_) -> #(Model, Effect(Msg)) {
  #(Model(current_scene: "Hola"), effect.none())
}

type Msg {
  UpdateScene(Text)
  ParentProvidedContextMsg(context.ParentProvidedContext)
}

fn update(model: Model, msg: Msg) -> #(Model, Effect(Msg)) {
  case echo msg {
    UpdateScene(scene) -> #(Model(current_scene: scene), effect.none())
    ParentProvidedContextMsg(context.ParentProvidedContext(wibble:, wobble:)) -> {
      let new_scene = wibble <> " " <> wobble |> int.to_string
      #(Model(current_scene: new_scene), effect.none())
    }
  }
}

fn view(model: Model) -> Element(Msg) {
  html.div([attribute.class("flex-1 overflow-y-auto p-4 md:p-6")], [
    html.div([attribute.class("card bg-base-100 shadow-xl")], [
      html.div([attribute.class("card-body")], [
        html.p([attribute.class("text-base md:text-lg")], [
          html.text(model.current_scene),
        ]),
      ]),
    ]),
  ])
}
