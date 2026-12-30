fn show[T](value T) string {
	return 'show ${value}'
}
struct O {
	inner struct {
		text string = show(4)
	}
}
fn main() {
	println(O{}.inner.text)
}
