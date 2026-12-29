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
	s := S(Hold{})
	if s is Hold { println(s.cb()) }
}
