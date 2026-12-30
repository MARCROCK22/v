module main

@[flag]
pub enum Perm {
	r
	w
	x
}

pub struct Box {
pub:
	k int
	v Perm = .r | .w
}



fn main() {
	println(Box{}.v)
}
