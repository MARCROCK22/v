fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb fn () string = fn () string {
		t := spawn show(4)
		return t.wait()
	}
}
fn main() {
	h := Hold{}
	println(h.cb())
}
