module main

import lib

struct Loop {
	n int
}

fn main() {
	m := lib.Maker[Loop]{
		make: fn () Loop {
			return Loop{1}
		}
		list: fn () []Loop {
			return [Loop{2}]
		}
	}
	println(lib.direct(m).n)
	$if a ? { println(lib.local(m).n) }
	$if b ? { println(lib.first(m).n) }
	$if c ? { println(lib.value(m).n) }
}
