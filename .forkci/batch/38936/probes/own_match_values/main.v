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



fn main() {
	$match o_size {
		4 { println('four') }
		5 { println('five') }
		$else { println('else') }
	}
	$match o_size {
		1, 2 { println('1 or 2') }
		4, 5 { println('4 or 5') }
		$else { println('else') }
	}
	$match o_size {
		7 { println('seven') }
		$else { println('not seven') }
	}
	$match o_name {
		'y' { println('y') }
		'x' { println('x') }
		$else { println('else') }
	}
	$match o_on {
		false { println('false') }
		true { println('true') }
	}
	$match ONum {
		string { println('string') }
		int { println('int') }
		$else { println('else') }
	}
	value := $match o_size {
		5 { 'expr five' }
		$else { 'expr else' }
	}
	println(value)
}
