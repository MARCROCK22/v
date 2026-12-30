module main

import shape

fn f[T](v T) string {
	$if T is int && shape.size == 5 {
		return 'int5 ${v}'
	} $else $if T is string && (shape.on || shape.size == 9) {
		return 'string ${v}'
	} $else {
		return 'other ${v}'
	}
}

struct G[T] {
	v T
}

fn (g G[T]) show() string {
	$if T is $int {
		return 'method int ${g.v}'
	}
	$if shape.size == 5 {
		return 'method 5 ${g.v}'
	}
	return 'wrong'
}

fn outer[T](v T) string {
	mut s := ''
	$if shape.on {
		s = f[T](v)
	}
	$if shape.off {
		s = 'wrong'
	}
	return s + '!'
}

fn main() {
	println(f[int](1))
	println(f[string]('a'))
	println(f[bool](true))
	println(G[int]{ v: 2 }.show())
	println(G[string]{ v: 'b' }.show())
	println(outer[int](3))
	println(outer[f64](3.5))
}
