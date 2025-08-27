import client/components/context_component
import gleam/int
import gleam/list
import lustre/attribute.{class}
import lustre/effect.{type Effect}
import lustre/element.{type Element}
import lustre/element/html.{text}
import lustre/event
import shared/context.{ParentProvidedContext, parent_provided_context_to_json}

// --- MODEL -------------------------------------------------------------------

pub opaque type Model {
  Model(counter: Int)
}

pub fn init() {
  let assert Ok(_) = context_component.register()
  let effect_provider =
    effect.provide(
      context.context_name,
      parent_provided_context_to_json(ParentProvidedContext("Hello, Init", 0)),
    )
  #(Model(counter: 0), effect_provider)
}

// --- UPDATE ------------------------------------------------------------------

pub opaque type Msg {

  UserClickedButton
}

pub fn update(model: Model, msg: Msg) -> #(Model, Effect(Msg)) {
  case echo msg {
    UserClickedButton -> {
      let new_counter = model.counter + 1
      let effect_provider =
        effect.provide(
          context.context_name,
          parent_provided_context_to_json(ParentProvidedContext(
            "Hello, Joe!",
            new_counter,
          )),
        )
      #(Model(counter: new_counter), effect_provider)
    }
  }
}

// --- VIEW --------------------------------------------------------------------

pub fn view(model: Model) -> Element(Msg) {
  html.div([attribute.class("flex flex-col h-screen bg-base-200 relative")], [
    html.button(
      [attribute.class("btn btn-primary"), event.on_click(UserClickedButton)],
      [
        html.text("Click me"),
      ],
    ),
    context_component.element(),
  ])
}
