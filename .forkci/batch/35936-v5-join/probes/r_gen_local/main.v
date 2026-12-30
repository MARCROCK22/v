module main

import re

struct S {
	x int
	y string
}

fn (s S) hi() string {
	return 'hi'
}

fn show[T](item T) string {
	mut s := ''
	$for field in T.fields {
		s += '${field.name} '
		value := item.$(field.name)
		s += '${value} '
	}
	$for method in T.methods {
		s += method.name + item.$method()
	}
	return s
}

fn fail() !int {
	return error('bad')
}

fn main() {
	println(re.len())
	println(show(S{1, 'z'}))
	fail() or { println(err.msg()) }
	mut l := [3, 1, 2]
	l.sort(a > b)
	println(l)
	println(l.map(it * 2))
	println(l.filter(it > 1))
	for item in l {
		println(item.str())
	}
	if value := fail() {
		println(value)
	} else {
		println(err)
	}
	fun := fn [l] (value int) string {
		return value.str() + l.len.str()
	}
	println(fun(5))
}
