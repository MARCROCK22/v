fn show[T](value T) string {
	return 'show ${value}'
}
f := show[int]
println(f(4))
