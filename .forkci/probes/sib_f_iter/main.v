fn show[T](value T) { println(value) }
struct Command { mut: n int }
fn (mut c Command) next() ?int { show('next') if c.n > 1 { return none } c.n++ return c.n }
struct App { cmd Command }
fn main() { app := App{} $for f in App.fields { for x in app.$(f.name) { println(x) } } }
