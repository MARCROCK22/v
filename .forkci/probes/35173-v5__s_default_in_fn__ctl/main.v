fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
fn go_on() { println(Hold{}.cb()) }
_ := show(u8(9))
go_on()
