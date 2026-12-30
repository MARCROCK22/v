fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
struct Outer {
	Hold
}
_ := show(u8(9))
o := Outer{}
println(o.cb())
