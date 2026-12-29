@[has_globals]
module main
fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
__global gh Hold
fn main() {
	_ := show(u8(9))
	println(gh.val)
	println(isnil(gh.cb))
}
