fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
type S = Hold | int
fn main() {
	_ := show(u8(9))
	s := S(Hold{})
	if s is Hold { println(s.cb()) }
}
