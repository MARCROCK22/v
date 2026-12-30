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


const chosen = $if o_size == 5 { 'const then' } $else { 'const else' }

struct Config {
	n int = $if o_on { 11 } $else { 12 }
}

fn twice(n int) int {
	return n * 2
}

fn ret() string {
	return $if o_on { 'returned' } $else { 'wrong' }
}

fn opt() ?string {
	$if o_size == 5 {
		return 'some'
	} $else {
		return none
	}
}

fn main() {
	a := $if o_size == 5 { 'text' } $else { 0 }
	println(a.len)
	println($if o_on { 'arg' } $else { 'wrong' })
	println(twice($if o_off { 1 } $else { 2 }))
	c := [$if o_on { 3 } $else { 4 }, 5]
	println(c)
	d := Config{}
	println(d.n)
	e := Config{ n: $if o_size > 4 { 9 } $else { 8 } }
	println(e.n)
	println(chosen)
	println(ret())
	println(opt() or { 'none' })
	mut m := 0
	m = $if o_size == 5 { 7 } $else { 8 }
	println(m)
}
