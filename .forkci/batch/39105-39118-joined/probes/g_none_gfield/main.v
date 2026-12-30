module main

struct Box[T] {
	x T
	m map[string]int = {
		'a'
	}
}

fn main() {
	println(Box[int]{}.m)
}
