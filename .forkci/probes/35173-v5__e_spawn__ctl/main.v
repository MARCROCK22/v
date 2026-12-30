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
	_ := show(u8(9))
	h := Hold{}
	println(h.cb())
}
