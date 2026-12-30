module main

pub type Id = int

pub struct Box {
pub:
	k int
	v Id = Id(5)
}



fn main() {
	println(int(Box{}.v))
}
