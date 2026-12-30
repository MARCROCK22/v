module calc

import helper

pub fn inc(n int) int {
	return helper.add_hundred(n)
}

pub fn name() string {
	return 'calc'
}
