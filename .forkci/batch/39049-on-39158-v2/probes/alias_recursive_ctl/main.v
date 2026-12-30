import units

type MyDegree = f64

struct Node {
	value MyDegree
	next  []Node
}

fn main() {
	n := Node{ value: 1.25, next: [Node{ value: 2.25 }] }
	m := Node{ value: 1.25, next: [Node{ value: 2.75 }] }
	println(units.same(n, n))
	println(units.same(n, m))
}
