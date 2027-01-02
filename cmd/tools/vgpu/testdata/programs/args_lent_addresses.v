struct P {
mut:
	x    int
	y    int
	next int
}

struct Ast {
mut:
	nodes []P
	kept  []&P
}

fn (a &Ast) child(n &P, i int) int {
	return n.next + i
}

fn (a &Ast) child_node(n &P, i int) &P {
	id := a.child(n, i)
	if id >= a.nodes.len {
		return &a.nodes[0]
	}
	return unsafe { &a.nodes[id] }
}

fn same_node(n &P) &P {
	return unsafe { n }
}

fn sum(a &P, b &P) int {
	return a.x + b.y
}

struct T {
mut:
	a &Ast
}

fn (mut t T) walk(i int) int {
	node := t.a.nodes[i]
	mut n := *t.a.child_node(&node, 0)
	n.x += 100
	m := *(t.a.child_node(&n, 1))
	return node.x * 1000000 + n.x * 1000 + m.x + sum(&node, &m)
}

fn main() {
	mut a := &Ast{}
	for i in 0 .. 6 {
		a.nodes << P{i, i * 2, i + 1}
	}
	mut t := T{a}
	for i in 0 .. 6 {
		println(t.walk(i))
		k3 := a.nodes[i]
		a.kept << same_node(&k3)
	}
	println(a.kept.map(it.x))
	println(a.nodes.map(it.x))
}
