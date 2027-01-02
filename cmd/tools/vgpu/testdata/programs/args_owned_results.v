struct Node {
mut:
	kind int
	a    i64
	b    [3]int
	s    string
	list []int
}

struct Tree {
mut:
	nodes []Node
	root  Node
}

interface Maker {
	make(n int) Node
}

struct M1 {
	base Node
}

fn (m M1) make(n int) Node {
	return m.base
}

const fixed_node = Node{
	kind: 77
	s:    'const'
}

type Any = Node | int

fn (t &Tree) value(i int) Node {
	return t.nodes[i]
}

fn (t &Tree) get_root() Node {
	return t.root
}

fn (t &Tree) maybe(i int) ?Node {
	if i >= t.nodes.len {
		return none
	}
	return t.value(i)
}

fn (t &Tree) must(i int) !Node {
	if i < 0 {
		return error('negative')
	}
	return t.nodes[i]
}

fn (t &Tree) pass(i int) ?Node {
	return t.maybe(i)
}

fn pick(c bool, a Node, b Node) Node {
	return if c { a } else { b }
}

fn same(a Node) Node {
	return a
}

fn constant_node() Node {
	return fixed_node
}

fn any_node(a Any) Node {
	if a is Node {
		return a
	}
	return Node{
		kind: -1
	}
}

fn local_ref() (&Node, Node) {
	n := Node{
		kind: 5
	}
	return &n, n
}

fn kept() Node {
	n := Node{
		kind: 6
	}
	p := &n
	if p.kind == 6 {
		return n
	}
	return *p
}

fn from_map(m map[string]Node, k string) Node {
	return m[k] or { return fixed_node }
}

fn from_map2(m map[string]Node, k string) Node {
	return m[k] or { fixed_node }
}

fn closure_node(f fn (int) Node, i int) Node {
	return f(i)
}

fn main() {
	mut t := Tree{}
	for i in 0 .. 5 {
		t.nodes << Node{
			kind: i
			s:    'n${i}'
			list: [i]
		}
	}
	t.root = t.value(3)
	mut r := t.get_root()
	r.kind = 9
	println(t.root.kind)
	t.nodes << t.value(1)
	t.nodes[0] = t.value(2)
	println(t.nodes)
	mut x := t.maybe(2) or { Node{} }
	x.kind++
	x.b[1] = 4
	println(x)
	println(t.nodes[2].b)
	y := t.maybe(50) or { t.root }
	println(y.kind)
	mut z := t.maybe(50) or { fixed_node }
	z.kind = 1
	println(fixed_node.kind)
	println(z.s)
	w := t.must(-1) or {
		println(err)
		t.value(4)
	}
	println(w.s)
	if q := t.pass(1) {
		println(q.s)
	}
	if q := t.pass(11) {
		println(q.s)
	} else {
		println('none')
	}
	a := t.value(1)
	b := t.value(2)
	mut c := pick(true, a, b)
	c.kind = 100
	println('${a.kind} ${b.kind} ${c.kind}')
	c = pick(false, a, b)
	c.kind = 100
	println('${a.kind} ${b.kind} ${c.kind}')
	mut d := same(a)
	d.kind = 40
	println(a.kind)
	mut e := constant_node()
	e.kind = 2
	println(constant_node().kind)
	mut f := any_node(a)
	f.kind = 41
	println(a.kind)
	println(any_node(Any(3)).kind)
	g, h := local_ref()
	println('${g.kind} ${h.kind} ${kept().kind}')
	mut m := map[string]Node{}
	m['a'] = t.value(1)
	m['b'] = a
	mut u := from_map(m, 'a')
	u.kind = 50
	mut v := from_map(m, 'zz')
	v.kind = 51
	mut u2 := from_map2(m, 'a')
	u2.kind = 50
	mut v2 := from_map2(m, 'zz')
	v2.kind = 51
	println(m)
	println(fixed_node.kind)
	mk := Maker(M1{
		base: a
	})
	mut n := mk.make(1)
	n.kind = 60
	println(mk.make(2).kind)
	println(closure_node(fn [t] (i int) Node {
		return t.value(i)
	}, 2).kind)
	println(closure_node(fn [t] (i int) Node {
		return t.nodes[i]
	}, 3).kind)
	for i in 0 .. 3 {
		k := if i == 1 { t.value(i) } else { a }
		mut list := []Node{}
		list << k
		list << if i == 1 { a } else { t.value(4) }
		list << match i {
			0 { a }
			1 { t.root }
			else { t.value(0) }
		}
		println(list.map(it.kind))
		list[0].kind = 99
		println('${a.kind} ${k.kind} ${t.root.kind}')
	}
	println(t.value(1) == a)
	println(same(t.value(1)).s + same(same(a)).s)
	println(t.value(1).list.len + t.value(2).b.len)
}
