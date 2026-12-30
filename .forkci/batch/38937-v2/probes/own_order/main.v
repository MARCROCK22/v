module main

__global calls []string

pub fn next(s string) int {
	calls << s
	return calls.len
}

pub fn log() []string {
	return calls
}

pub struct Box {
pub:
	a int   = next('a')
	b []int = [next('b')].map(it * 10)
	c int   = next('c')
	d [2]int = [2]int{init: 1}
}

pub struct Outer {
pub:
	x int = next('x')
	box Box
	y int = next('y')
}



fn main() {
	b := Box{}
	println(log().len)
	mut l := log().clone()
	l.sort()
	println(l)
	o := Outer{y: 5}
	println(log().len)
	println(o.y)
	println(b.b.len)
}
