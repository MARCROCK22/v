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
	$if o_size == 1 {
		println('one')
	} $else $if o_size == 5 {
		println('five')
	} $else {
		println('other')
	}
	$if linux && o_size == 1 {
		println('one')
	} $else $if o_off {
		println('off')
	} $else $if ONum is string {
		println('string')
	} $else {
		println('last')
	}
	$if windows {
		println('windows')
	} $else $if o_on {
		println('on')
	}
	$if o_on {
		$if o_size == 5 {
			$if !o_off {
				println('nested')
			}
		}
	} $else $if o_size == 5 {
		println('wrong')
	}
	$if o_off {
		println('wrong')
	}
	$if o_off {
	} $else {
		println('empty then')
	}
}
