module main

struct Box {
	v int = match 7 { 7 { 1 } else { 2 } }
}

fn main() {
	println(Box{}.v)
}
