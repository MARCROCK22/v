module main

const size = 3

pub struct Box {
pub:
	k int
	v map[string]int = {
		'a': [1, 2].map(it + 1)[0]
		'${size}': size
	}
}



fn main() {
	println(Box{}.v)
}
