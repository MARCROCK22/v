fn find(n int) ?int {
	return n
}

pub struct Box {
	v int = if x := find(1) { x } else { 0 }
}

fn main() {
	println(Box{}.v)
}
