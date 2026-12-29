fn show[T](value T) { println(value) }
struct Command { n int }
fn (a Command) == (b Command) bool { show('eq') return a.n == b.n }
struct App { cmd Command }
fn main() { app := App{ cmd: Command{ n: 2 } } $for f in App.fields { println(app.$(f.name) == app.$(f.name)) } }
