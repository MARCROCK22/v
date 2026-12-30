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


$if o_on {
	const c0 = 1
} $else {
	const c0 = 0
}

$if !o_on {
	const c1 = 1
} $else {
	const c1 = 0
}

$if o_size != 6 {
	const c2 = 1
} $else {
	const c2 = 0
}

$if o_size == 6 || o_on {
	const c3 = 1
} $else {
	const c3 = 0
}

$if o_size == 5 && o_off {
	const c4 = 1
} $else {
	const c4 = 0
}

$if o_name == 'x' {
	const c5 = 1
} $else {
	const c5 = 0
}

$if 5 >= o_size {
	const c6 = 1
} $else {
	const c6 = 0
}

$if !(o_size == 6) {
	const c7 = 1
} $else {
	const c7 = 0
}

$if linux && o_on {
	const c8 = 1
} $else {
	const c8 = 0
}

$if o_size == 5 && linux {
	const c9 = 1
} $else {
	const c9 = 0
}

$if windows && o_on {
	const c10 = 1
} $else {
	const c10 = 0
}

$if o_name.len == 1 {
	const c11 = 1
} $else {
	const c11 = 0
}


fn main() {
	println(c0)
	println(c1)
	println(c2)
	println(c3)
	println(c4)
	println(c5)
	println(c6)
	println(c7)
	println(c8)
	println(c9)
	println(c10)
	println(c11)
}
