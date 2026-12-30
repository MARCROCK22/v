fn show[T](value T) string {
	return 'show ${value}'
}
struct Command {}
fn (c Command) run() string { return show(1) }
struct Hold {
	cb  fn () string = fn () string {
		mut r := ''
		$for m in Command.methods { r += Command{}.$m() }
		return r
	}
	val int = 3
}
fn main() {
	_ := show(u8(9))
	println((Hold{}.cb)())
}
