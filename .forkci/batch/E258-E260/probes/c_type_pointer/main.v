struct Node {
	value int
}

fn find() ?&Node {
	return none
}

const x = find() or { &Node{5} }

fn main() {
	println(x.value)
}
