module main

type ONum = int
type OText = string

enum OKind {
	red
	green
}

struct OBox {
	n int
}

const o_size = 5
const o_zero = 0
const o_hex = 0x10
const o_big = 1_000_000
const o_on = true
const o_off = false
const o_name = 'x'
const o_path = 'a/b is c'
const o_empty = ''
const o_ratio = 1.5
const o_letter = `a`
const o_newline = `\n`
const o_mode = OKind.red
const o_doubled = o_size * 2
const o_casted = u8(5)
const o_minus = -5
const o_hidden = 5

fn five() int {
	return 5
}

fn use() int {
	return o_hidden
}


fn f[T](v T) string {
	$if T is int && o_size == 5 {
		return 'int5 ${v}'
	} $else $if T is string && (o_on || o_size == 9) {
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
	$if o_size == 5 {
		return 'method 5 ${g.v}'
	}
	return 'wrong'
}

fn outer[T](v T) string {
	mut s := ''
	$if o_on {
		s = f[T](v)
	}
	$if o_off {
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
