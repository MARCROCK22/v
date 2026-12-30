module main

import shape

const chosen = $if shape.size == 5 { 'const then' } $else { 'const else' }

struct Config {
	n int = $if shape.on { 11 } $else { 12 }
}

fn twice(n int) int {
	return n * 2
}

fn ret() string {
	return $if shape.on { 'returned' } $else { 'wrong' }
}

fn opt() ?string {
	$if shape.size == 5 {
		return 'some'
	} $else {
		return none
	}
}

fn main() {
	a := $if shape.size == 5 { 'text' } $else { 0 }
	println(a.len)
	println($if shape.on { 'arg' } $else { 'wrong' })
	println(twice($if shape.off { 1 } $else { 2 }))
	c := [$if shape.on { 3 } $else { 4 }, 5]
	println(c)
	d := Config{}
	println(d.n)
	e := Config{ n: $if shape.size > 4 { 9 } $else { 8 } }
	println(e.n)
	println(chosen)
	println(ret())
	println(opt() or { 'none' })
	mut m := 0
	m = $if shape.size == 5 { 7 } $else { 8 }
	println(m)
}
