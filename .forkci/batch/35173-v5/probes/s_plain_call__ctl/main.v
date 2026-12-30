fn show[T](value T) string {
	return 'show ${value}'
}
_ := show(u8(9))
println(show(4))
