module other

struct Base {
	n int
}

pub interface Item {
	n int
}

fn show_map_item(m map[string]Item) {
	println(m)
	println('${m}')
	println(m.str())
	for k, v in m {
		println('${k} ${v}')
		println(v)
	}
	x := m['a'] or { return }
	println(x)
	println(m.values())
	n := m.clone()
	println(n)
}

pub fn show_item() {
	show_map_item({
		'a': Item(Base{3})
	})
}

pub interface TwinItem {
	n int
}

fn show_map_twin_item(m map[string]TwinItem) {
	println(m)
	println('${m}')
	println(m.str())
	for k, v in m {
		println('${k} ${v}')
		println(v)
	}
	x := m['a'] or { return }
	println(x)
	println(m.values())
	n := m.clone()
	println(n)
}

pub fn show_twin_item() {
	show_map_twin_item({
		'a': TwinItem(Base{3})
	})
}
