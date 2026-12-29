fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

struct Base {}
fn (b Base) hello() string { return show('base') }
struct Derived { Base }
fn (d Derived) own() string { return d.hello() + show('own') }
fn main() { $for m in Derived.methods { println(Derived{}.$m()) } }
