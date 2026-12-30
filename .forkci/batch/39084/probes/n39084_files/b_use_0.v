module main

import shape

fn use_0() int {
	mut n := 0
	$if chosen == 'size' {
		n += 1
	}
	$if third == 2 {
		n += 2
	}
	$match third {
		shape.one {
			n += 100
		}
		2 {
			n += 4
		}
	}
	$match own {
		shape.size {
			n += 8
		}
		$else {
			n += 200
		}
	}
	return n
}
