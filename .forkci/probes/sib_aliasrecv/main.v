fn show[T](value T) {
	println(value)
}

struct Command {}

type Cmd = Command
fn (c Cmd) run() { show(1) }
fn main() { $for method in Cmd.methods { Cmd(Command{}).$method() } }
