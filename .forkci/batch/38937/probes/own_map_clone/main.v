module main

const table = {
	'a': 1
}

pub struct Box {
pub:
	k int
	v map[string]int = table.clone()
}



fn main() {
	println(Box{}.v)
}
