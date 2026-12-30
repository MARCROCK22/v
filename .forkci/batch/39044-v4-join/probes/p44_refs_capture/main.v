@[heap]
struct Item {
mut:
	id int
}

mut items := [&Item{1}]
for mut item in items {
	f := fn [item] () int {
		return item.id
	}
	g := fn [item] () &Item {
		return item
	}
	l := fn [item] () []&Item {
		return [item]
	}
	item.id = 5
	println(f())
	println(g().id)
	println(l()[0].id)
}
