module main

const table = {
	'a': 1
}

pub struct Box {
pub:
	k int
	v map[string]int = {
		...table
		'b': 2
	}
}



fn main() {
	println(Box{}.v)
}
