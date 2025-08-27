

## Setup

In client folder:
```bash
npm install
```

Run server:
```bash
MODE=dev PORT=3000 gleam run
```

In client folder (in separate terminal):
```bash
vite
```


## Reproduce bug

1. Go to http://localhost:3000/app/groceries
2. Continuously click on the button "Click me" - should update the counter and will stop updating after a while

## source 

component is in client/src/client/components/context_component.gleam
used in client/src/client/pages/groceries.gleam