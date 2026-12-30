module main

const my_size = 5
const my_on = true
const my_name = 'x'
const my_minus = -5


fn f[T](v T) string {
	x := 'int'
	y := 'six'
	$if T is int && my_size == 5 {
		return x
	} $else $if my_size == 6 {
		return y
	}
	return 'other'
}


fn main() {
	println(f[int](1))
	println(f[string]('a'))
}
