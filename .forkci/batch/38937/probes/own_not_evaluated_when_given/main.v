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
}



fn main() {
	b := Box{a: 1, b: [2]}
	println(log())
	println("${b.a} ${b.b}")
	if false {
		_ := Box{}
	}
	println(log())
}
