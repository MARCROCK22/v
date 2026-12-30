module other

pub type Item = int

pub fn (i Item) str() string {
	return 'item ${int(i)}'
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
		'a': Item(3)
	})
}

pub type TwinItem = int

pub fn (i TwinItem) str() string {
	return 'item ${int(i)}'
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
		'a': TwinItem(3)
	})
}
