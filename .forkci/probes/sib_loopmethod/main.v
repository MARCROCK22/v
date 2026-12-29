fn show[T](value T) {
	println(value)
}

struct Command {}

struct App {}
fn (a App) all() { $for method in Command.methods { Command{}.$method() } }
fn (c Command) run() { show(1) }
fn main() { App{}.all() }
