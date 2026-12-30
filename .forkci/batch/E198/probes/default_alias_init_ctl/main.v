type Three = [3]int

struct Row {
	same Three = Three{init: 7}
	id   int
}

fn main() {
	r := Row{}
	println(r.same[1])
}
