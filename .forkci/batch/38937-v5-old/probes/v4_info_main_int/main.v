const size = 3

pub struct Box {
pub:
	k int
	v int = size
}

fn main() {
	size := 500
	println(Box{}.v)
	println(size)
}
