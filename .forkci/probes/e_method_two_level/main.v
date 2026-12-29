fn show[T](value T) string {
	return "show ${value}"
}

struct Inner {}
fn (i Inner) deep() string { return show('deep') }
struct Outer {}
fn (o Outer) go_on() string {
	mut r := ''
	$for m in Inner.methods { r += Inner{}.$m() }
	return r
}
fn main() { $for m in Outer.methods { println(Outer{}.$m()) } }
