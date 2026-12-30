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


$if o_size == 5 {
	fn selected() string {
		return 'then'
	}
} $else {
	fn selected() string {
		return 'else'
	}
}

$if o_size >= 6 {
	const limit = 60
} $else $if o_size >= 3 {
	const limit = 30
} $else {
	const limit = 0
}

$if o_on {
	struct Item {
		field int = 1
	}

	fn (i Item) show() string {
		return 'shown'
	}

	enum Color {
		blue
	}

	type Alias = int
} $else {
	struct Item {
		field int = 2
	}
}

$if o_name == 'x' && o_size == 5 {
	import os
	fn os_name() string {
		return if os.getwd().len > 0 { 'ok' } else { 'no' }
	}
} $else {
	fn os_name() string {
		return 'wrong'
	}
}

$if limit == 30 {
	const chained = 1
} $else {
	const chained = 2
}

fn main() {
	println(selected())
	println(limit)
	println(Item{}.field)
	println(Item{}.show())
	println(Color.blue)
	println(os_name())
	println(chained)
	println(Alias(3))
}
