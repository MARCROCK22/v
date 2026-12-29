module main

import plain

@[export: 'lib_taking']
pub fn taking(x plain.Item) int {
	return x.n
}

@[export: 'lib_making']
pub fn making(n int) plain.Item {
	return plain.make(n)
}

pub fn unexported(x plain.Item) int {
	return x.n
}

@[export: 'lib_control']
pub fn control(n int) int {
	return n
}
