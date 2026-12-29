fn show[T](value T) { println(value) }
struct Command {}
fn (c Command) str() string { show('in str') return 'cmd' }
struct App { cmd Command }
fn main() { app := App{} $for f in App.fields { println(app.$(f.name)) } }
