module main

fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

fn get(n int) !int {
	return if n > 0 { n } else { error("bad") }
}

pub struct Box {
pub:
	k int
	v ?int = [1, 2].map(it + 1)[0]
}



fn main() {
	println(Box{}.v or { -1 })
}
