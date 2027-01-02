struct Node {
	name string
	kids Nodes
}

type Nodes = []Node

type Json = []Json | map[string]Json | int

type Items = []Json

fn main() {
	n := Node{'a', Nodes([Node{'b', Nodes([]Node{})}])}
	println(n.kids.len)
	j := Json([Json(1), Json(2)])
	items := Items([j, j])
	println(items.len)
}
