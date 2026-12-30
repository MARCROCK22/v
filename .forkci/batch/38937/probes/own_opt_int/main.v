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
	v ?int = 5
}



fn main() {
	println(Box{}.v or { -1 })
}
