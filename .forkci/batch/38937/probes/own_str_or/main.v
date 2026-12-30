module main

pub enum Kind {
	a
	b
}

const size = 3
const name = 'b'

struct P {
	x int = 1
}

const p = P{}

fn find_name(n int) ?string {
	return if n > 0 { 'n' } else { none }
}

pub struct Box {
pub:
	k int
	v string = find_name(0) or { '${size}!' }
}



fn main() {
	println(Box{}.v)
}
