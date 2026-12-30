module main

pub enum Kind {
	a
	b
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from(1) or { .a }
}



fn main() {
	println(Box{}.v)
}
