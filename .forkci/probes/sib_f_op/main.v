fn show[T](value T) { println(value) }
struct Command { n int }
fn (a Command) + (b Command) Command { show('plus') return Command{ n: a.n + b.n } }
struct App { cmd Command }
fn main() { app := App{ cmd: Command{ n: 2 } } $for f in App.fields { r := app.$(f.name) + app.$(f.name) println(r.n) } }
