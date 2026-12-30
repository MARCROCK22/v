fn show[T](value T) string {
	return 'show ${value}'
}
_ := show(u8(9))
f := show[int]
println(f(4))
