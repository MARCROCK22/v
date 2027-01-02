struct Item {
mut:
	a int
	b string
}

struct Store {
mut:
	list []Item
	one  Item
}

fn (m &Store) both(i int) (&Item, &Item) {
	return m.one, m.list[i]
}

fn (m &Store) after(i int) (int, &Item) {
	return i, m.list[i]
}

fn (m &Store) copied(i int) (&Item, int) {
	k := *m
	mut j := k
	j.one.a = 3
	return j.one, i
}

fn lend(m &Store) &Item {
	return m.one
}

fn kept(a int) &Item {
	k := Store{
		one: Item{a, 'kept'}
	}
	return lend(k)
}

fn first(a int) &Item {
	for k in [Item{a, 'first'}] {
		return k
	}
	return &Item{}
}

fn part(a int) &Item {
	k := Store{
		one: Item{a, 'part'}
	}
	return k.one
}

fn main() {
	mut m := Store{
		list: [Item{1, 'x'}, Item{2, 'y'}]
	}
	p, q := m.both(1)
	_, r := m.after(0)
	s, n := m.copied(5)
	m.list[1].a = 50
	m.list[0].a = 40
	m.one.a = 60
	println('${p.a} ${q.a} ${r.a} ${s.a} ${n}')
	k, l := kept(8), kept(9)
	println('${k.a} ${l.a} ${k.b}')
	f, g := first(10), first(11)
	println('${f.a} ${g.a} ${f.b}')
	x, y := part(12), part(13)
	println('${x.a} ${y.a} ${x.b}')
}
