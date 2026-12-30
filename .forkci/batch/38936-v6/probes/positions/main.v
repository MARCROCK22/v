module main

import shape

fn worker(n int) int {
	$if shape.size == 5 {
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
		$if shape.size == 5 {
			return base + n
		} $else {
			return 0
		}
	}
	println(add(3))
	t := spawn worker(4)
	println(t.wait())
	for i in 0 .. 5 {
		$if shape.on {
			if i == 1 {
				continue
			}
		}
		$if shape.size == 5 {
			if i == 3 {
				break
			}
		}
		println(i)
	}
	v := fails() or {
		$if shape.on {
			println(err)
		}
		7
	}
	println(v)
	defer {
		$if shape.size == 5 {
			println('deferred')
		}
	}
	if shape.size == 5 {
		$if shape.on {
			println('in if')
		}
	}
	match shape.size {
		5 {
			$if shape.on {
				println('in match')
			}
		}
		else {}
	}
	println([1, 2, 3].map(fn (n int) int {
		$if shape.on {
			return n * 2
		} $else {
			return n
		}
	}))
	unsafe {
		$if shape.on {
			println('in unsafe')
		}
	}
	assert shape.size == 5
	mut only := 0
	$if shape.on {
		only = 1
	}
	println(only)
}
