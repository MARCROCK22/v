module main

type Num = int
type Text = string

enum Kind {
	red
	green
}

struct Box {
	n int
}

const size = 5
const zero = 0
const hex = 0x10
const big = 1_000_000
const on = true
const off = false
const name = 'x'
const path = 'a/b is c'
const empty = ''
const ratio = 1.5
const letter = `a`
const newline = `\n`
const mode = Kind.red
const doubled = size * 2
const casted = u8(5)
const minus = -5
const hidden = 5

fn five() int {
	return 5
}

fn use() int {
	return hidden
}

fn main() {
	$if Kind.red == Kind.red {
		println('then')
	} $else {
		println('else')
	}
}
