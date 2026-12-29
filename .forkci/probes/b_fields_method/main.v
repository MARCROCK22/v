fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

struct Inner { n int }
fn (i Inner) get() string { return show(i.n) }
struct O { a Inner b Inner }
fn main() {
	o := O{Inner{1}, Inner{2}}
	$for f in O.fields { println(o.$(f.name).get()) }
}
