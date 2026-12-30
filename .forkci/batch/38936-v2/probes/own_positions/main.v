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


fn worker(n int) int {
	$if o_size == 5 {
		return n * 2
	} $else {
		return n
	}
}

fn fails() !int {
	return error('failed')
}

fn main() {
	base := 2
	add := fn [base] (n int) int {
		$if o_size == 5 {
			return base + n
		} $else {
			return 0
		}
	}
	println(add(3))
	t := spawn worker(4)
	println(t.wait())
	for i in 0 .. 5 {
		$if o_on {
			if i == 1 {
				continue
			}
		}
		$if o_size == 5 {
			if i == 3 {
				break
			}
		}
		println(i)
	}
	v := fails() or {
		$if o_on {
			println(err)
		}
		7
	}
	println(v)
	defer {
		$if o_size == 5 {
			println('deferred')
		}
	}
	if o_size == 5 {
		$if o_on {
			println('in if')
		}
	}
	match o_size {
		5 {
			$if o_on {
				println('in match')
			}
		}
		else {}
	}
	println([1, 2, 3].map(fn (n int) int {
		$if o_on {
			return n * 2
		} $else {
			return n
		}
	}))
	unsafe {
		$if o_on {
			println('in unsafe')
		}
	}
	assert o_size == 5
	mut only := 0
	$if o_on {
		only = 1
	}
	println(only)
}
