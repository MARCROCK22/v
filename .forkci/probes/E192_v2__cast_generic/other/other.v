module other

pub fn show[T](n int) {
	println(T(n))
	println(T(n).str())
	println((T(n)).str())
	x := T(n)
	println('${x}')
}
