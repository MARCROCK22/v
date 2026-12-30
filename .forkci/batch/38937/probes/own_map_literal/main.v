module main



pub struct Box {
pub:
	k int
	v map[string]int = {
		'a': 1
	}
}



fn main() {
	println(Box{}.v)
}
