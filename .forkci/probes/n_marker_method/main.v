fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
fn C.no_such_function() int
struct K {}
fn (k K) generic_default() int { return C.no_such_function() }
fn main() {
	println(show(true))
	println(Hold{}.cb())
}
