fn show[T](value T) string {
	return "show ${value}"
}

struct A { n int }
struct B { s string }
fn (a A) str() string { return show(a.n) }
fn (b B) str() string { return show(b.s) }
type AB = A | B
fn main() {
	x := AB(A{1})
	$for v in AB.variants { if x is v { println(x) } }
}
