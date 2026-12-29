fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run() { show(1) }
fn (c Command) stop() { show('stop') }
fn main() { $for method in Command.methods { $if method.name == 'run' { Command{}.$method() } } }
