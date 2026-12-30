module tree

import right

pub struct Leaf {
pub:
	n int
}

pub type Node = Leaf | right.Item | []Node

pub fn text(n Node) string {
	return match n {
		Leaf { 'leaf ${n.n}' }
		right.Item { 'item ${n.b}' }
		[]Node { 'nodes ${n.map(text(it))}' }
	}
}

pub fn wrap[T](v T) Node {
	return Node(v)
}
