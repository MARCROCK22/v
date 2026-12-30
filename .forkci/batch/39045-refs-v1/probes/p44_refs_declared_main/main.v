struct Item {
mut:
	id int
}

fn id_of(item &Item) int {
	return item.id
}

fn value_id(item Item) int {
	return item.id
}

fn main() {
	mut items := [&Item{1}, &Item{2}]
	for mut item in items {
		old := item
		both, step := item, 10
		item.id += step
		println(old.id)
		println(both.id)
		println(id_of(old))
		println((*old).id)
	}
	mut named := {
		'a': &Item{3}
	}
	for _, mut item in named {
		old := (item)
		item.id = 4
		println(old.id)
	}
}
