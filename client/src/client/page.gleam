import lustre/effect.{type Effect}
import lustre/element.{type Element}

import client/pages/flow
import client/pages/groceries
import client/pages/index
import client/route
import shared/view/error

// --- MODEL -------------------------------------------------------------------

pub opaque type Page {
  Index
  Groceries(model: groceries.Model)
  Flow(model: flow.Model)
  NotFound
}

pub fn init(route: route.Route) -> #(Page, Effect(Msg)) {
  case route {
    route.Index -> #(Index, effect.none())
    route.Groceries ->
      groceries.init() |> lift_model_effect(Groceries, GotGroceriesMsg)
    route.Flow -> flow.init() |> lift_model_effect(Flow, GotFlowMsg)
    route.NotFound -> #(NotFound, effect.none())
  }
}

// --- UPDATE ------------------------------------------------------------------

pub opaque type Msg {
  GotGroceriesMsg(msg: groceries.Msg)
  GotFlowMsg(msg: flow.Msg)
}

pub fn update(page: Page, msg: Msg) -> #(Page, Effect(Msg)) {
  case page, msg {
    Groceries(model), GotGroceriesMsg(msg) ->
      groceries.update(model, msg)
      |> lift_model_effect(Groceries, GotGroceriesMsg)

    Flow(model), GotFlowMsg(msg) ->
      flow.update(model, msg) |> lift_model_effect(Flow, GotFlowMsg)

    _, _ -> #(page, effect.none())
  }
}

fn lift_model_effect(
  model_effect: #(model_type, Effect(msg_effect)),
  model_wrapper: fn(model_type) -> Page,
  effect_wrapper: fn(msg_effect) -> Msg,
) -> #(Page, Effect(Msg)) {
  let #(tuple_model, tuple_effect) = model_effect
  #(model_wrapper(tuple_model), effect.map(tuple_effect, effect_wrapper))
}

fn lift_model(
  model_effect: #(model, Effect(Msg)),
  wrapper: fn(model) -> Page,
) -> #(Page, Effect(Msg)) {
  let #(model, effect) = model_effect
  #(wrapper(model), effect)
}

// --- VIEW --------------------------------------------------------------------

pub fn view(page: Page) -> Element(Msg) {
  case page {
    Index -> index.view()
    Groceries(model) -> groceries.view(model) |> element.map(GotGroceriesMsg)
    Flow(model) -> flow.view(model) |> element.map(GotFlowMsg)
    NotFound -> error.not_found()
  }
}
