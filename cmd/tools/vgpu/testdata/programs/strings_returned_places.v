struct Item {
mut:
	a int
	b string
}

struct Store {
mut:
	list  []Item
	one   Item
	fixed [2]Item
}

fn (m &Store) maybe(i int) ?&Item {
	if i > 5 {
		return none
	}
	return m.list[i - 1]
}

fn (m &Store) checked(i int) !&Item {
	if i > 5 {
		return error('too big')
	}
	return m.fixed[i]
}

fn (m &Store) plain() &Item {
	return m.one
}

fn (m &Store) find(b string) ?&Item {
	for n in m.list {
		if n.b == b {
			return n
		}
	}
	return none
}

fn local() &Item {
	n := Item{7, 'local'}
	return n
}

fn main() {
	mut m := &Store{
		list: [Item{1, 'x'}, Item{2, 'y'}]
	}
	first := m.maybe(1) or { return }
	second := m.checked(1) or { panic(err) }
	third := m.plain()
	found := m.find('y') or { return }
	m.list[0].a = 50
	m.fixed[1].a = 60
	m.one.a = 70
	println('${first.a} ${second.a} ${third.a} ${found.b}')
	println(local().b)
	println(m.maybe(9) == none)
	m.checked(9) or { println(err) }
}
