fn show[T](value T) { println(value) }
struct Command { n int }
fn (c Command) run() { show(c.n) }
struct App { cmd Command }
fn main() { app := App{ cmd: Command{ n: 2 } } $for f in App.fields { v := app.$(f.name) v.run() } }
