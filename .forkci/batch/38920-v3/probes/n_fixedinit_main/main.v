module main

struct Box {
	v [2]int = [2]int{init: 3}
}

fn main() {
	println(Box{}.v)
}
