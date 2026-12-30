import left
import right

interface Named {
	name() string
}

struct Item {
	m int = 3
}

fn (i Item) name() string {
	return 'main'
}

fn kind(n Named) string {
	if n is left.Item {
		return 'left ${n.a}'
	}
	if n is right.Item {
		return 'right ${n.b}'
	}
	if n is Item {
		return 'main ${n.m}'
	}
	return 'none'
}

fn main() {
	println(kind(left.Item{}))
	println(kind(right.Item{}))
	println(kind(Item{}))
	n := Named(right.Item{ b: 8 })
	r := n as right.Item
	println(r.b)
}
