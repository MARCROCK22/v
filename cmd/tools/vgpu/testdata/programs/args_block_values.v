struct Pos {
	line int
	col  int
}

struct Node {
	kind  int
	pos   Pos
	name  string
	parts [3]int
mut:
	next &Node = unsafe { nil }
}

struct Tree {
mut:
	nodes []Node
	kept  []&Node
	last  &Node = unsafe { nil }
}

fn (p Pos) sum() int {
	return p.line + p.col
}

fn (n Node) with_kind(kind int) Node {
	return Node{
		...n
		kind: kind
	}
}

fn (t &Tree) at(i int) &Node {
	return unsafe { &t.nodes[i] }
}

fn (mut t Tree) keep(n &Node) {
	$if keep_nodes ? {
		t.kept << unsafe { n }
	}
	t.nodes[0].next = unsafe { nil }
}

fn (mut t Tree) store(n &Node) {
	$if linux || macos || windows {
		t.last = unsafe { n }
	} $else {
		t.kept << unsafe { n }
	}
}

fn grow(mut t Tree, n Node, again bool) int {
	for i in 0 .. 40 {
		t.nodes << Node{
			kind: i
		}
	}
	t.nodes[1] = Node{
		kind: 99
	}
	return n.kind + n.pos.sum() + n.parts[1] + if again { grow(mut t, n, false) } else { 0 }
}

fn deref(mut t Tree) int {
	p := t.at(1)
	return grow(mut t, *p, true)
}

fn choose(t &Tree, i int) Node {
	return if i > 1 { t.nodes[i] } else { *t.at(i) }
}

fn pick(mut t Tree, i int) int {
	a := if i == 0 { t.nodes[1] } else { *t.at(2) }
	b := if i == 0 {
		x := i + 1
		t.nodes[x]
	} else {
		y := i + 2
		t.nodes[y].with_kind(70)
	}
	c := match i {
		0 { a }
		1 { b }
		else { t.nodes[0].with_kind(3) }
	}
	mut d := if i < 2 { b } else { a }
	t.nodes[1] = Node{
		kind: 1000
	}
	d = if d.kind > 3 { d } else { c }
	d = d.with_kind(d.kind + 1)
	n := grow(mut t, if i == 1 { a } else { b.with_kind(5) }, false)
	return n + a.kind + 10 * b.kind + 100 * c.kind + 1000 * d.kind + b.pos.sum() + grow(mut t, if i == 1 {
		z := i
		t.nodes[z]
	} else {
		c
	}, false)
}

fn stores(mut t Tree) {
	x := Node{
		kind: 31
		name: 'kept'
	}
	t.store(&x)
	y := Node{
		kind: 32
		name: 'free'
	}
	t.keep(&y)
}

fn clobber(n int) int {
	x := [n, n + 1, n + 2, n + 3, n + 4, n + 5, n + 6, n + 7, n + 8, n + 9]!
	return if n > 0 { clobber(n - 1) + x[n % 10] } else { x[0] }
}

fn maybe(t &Tree, i int) ?Node {
	n := t.at(i)
	if n.kind > 2 {
		return none
	}
	return *n
}

fn main() {
	mut t := Tree{}
	for i in 0 .. 5 {
		t.nodes << Node{
			kind:  i + 1
			pos:   Pos{i, 2 * i}
			name:  'n${i}'
			parts: [i, i * i, 7]!
		}
	}
	println(deref(mut t))
	for i in 0 .. 3 {
		println(pick(mut t, i))
	}
	println(choose(&t, 0).name + choose(&t, 3).name)
	stores(mut t)
	println(clobber(50))
	println('${t.last.kind} ${t.last.name}')
	e := maybe(&t, 0) or { t.nodes[2] }
	f := maybe(&t, 3) or { *t.at(2) }
	println('${e.name} ${f.name} ${f.parts}')
	mut total := 0
	for i in 0 .. 200000 {
		total += choose(&t, i & 3).kind
		g := if i & 1 == 0 { t.nodes[3] } else { *t.at(4) }
		total += g.kind + g.pos.sum()
	}
	println(total)
}
