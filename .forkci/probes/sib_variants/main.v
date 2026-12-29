fn show[T](value T) {
	println(value)
}

struct Command {}

struct Two {}
type Sum = Command | Two
fn (c Command) run() { show(1) }
fn (c Two) run() { show('two') }
fn main() { s := Sum(Command{}) $for v in Sum.variants { if s is v { s.run() } } }
