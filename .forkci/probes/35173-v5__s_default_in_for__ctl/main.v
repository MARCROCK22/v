fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
_ := show(u8(9))
for i in 0 .. 1 {
	h := Hold{val: i}
	println(h.cb())
}
