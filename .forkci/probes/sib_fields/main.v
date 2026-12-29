fn show[T](value T) {
	println(value)
}

struct Command {}

struct App { cmd Command }
fn (c Command) run() { show(1) }
fn main() { app := App{} $for f in App.fields { app.$(f.name).run() } }
