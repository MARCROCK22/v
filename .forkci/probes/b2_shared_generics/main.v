module main

import generics

@[export: 'lib_taking']
pub fn taking(x generics.Item) int {
	return x.n
}

@[export: 'lib_making']
pub fn making(n int) generics.Item {
	return generics.make(n)
}

pub fn unexported(x generics.Item) int {
	return x.n
}

@[export: 'lib_control']
pub fn control(n int) int {
	return n
}
