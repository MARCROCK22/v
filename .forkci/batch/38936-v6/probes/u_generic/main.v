module main

import shape

fn f[T](v T) string {
	x := 'int'
	y := 'six'
	$if T is int && shape.size == 5 {
		return x
	} $else $if shape.size == 6 {
		return y
	}
	return 'other'
}

fn main() {
	println(f[int](1))
	println(f[string]('a'))
}
