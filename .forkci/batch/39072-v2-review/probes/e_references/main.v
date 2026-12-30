@[heap]
struct Node {
	size int
}

fn (n &Node) twice() int {
	return n.size * 2
}

type Nodes = []&Node

fn main() {
	mut nodes := Nodes([&Node{1}, &Node{2}])
	println(nodes.last().size + 1)
	println(nodes.first().twice() + 1)
	println(nodes.pop().twice() + 1)
	println(nodes.clone()[0].size + 1)
}
