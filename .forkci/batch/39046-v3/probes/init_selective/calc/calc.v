module calc

import helper { plus }

const inc = plus

pub fn get() int {
	return inc(1)
}
