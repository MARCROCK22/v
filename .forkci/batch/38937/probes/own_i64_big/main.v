module main



pub struct Box {
pub:
	k int
	v i64 = 1 << 40
}



fn main() {
	println(Box{}.v)
}
