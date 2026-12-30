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
	v ?int = find(0)
}



fn main() {
	println(Box{}.v or { -1 })
}
