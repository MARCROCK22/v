struct Node {
	value int
}

fn find() ?&Node {
	return none
}

fn main() {
	x := find() or { &Node{5} }
	println(x.value)
}
