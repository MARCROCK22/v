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
	mut items := [&Item{1}]
	for mut item in items {
		f := fn [mut item] () int {
			old := item
			item.id += 2
			return old.id
		}
		println(f())
	}
}
