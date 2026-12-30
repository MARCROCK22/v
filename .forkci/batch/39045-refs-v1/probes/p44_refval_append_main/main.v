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
		old := item
		mut list := []Item{}
		list << old
		println(list[0].id)
	}
}
