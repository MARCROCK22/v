module main

pub enum Kind {
	a
	b
}

pub struct Box {
pub:
	k int
	v Kind = Kind.b
}



fn main() {
	println(Box{}.v)
}
