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
	b int = next('b')
	c int   = next('c')
}



fn main() {
	b := Box{}
	println(log())
	println("${b.a} ${b.b} ${b.c}")
	_ := Box{b: next("z")}
	println(log())
}
