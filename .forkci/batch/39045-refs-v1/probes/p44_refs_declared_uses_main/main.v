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
		println(voidptr(old) == voidptr(item))
		mut kept := []&Item{}
		kept << old
		item.id = 5
		println(kept[0].id)
		list := [old]
		println(list[0].id)
		mut other := item
		other.id = 6
		println(item.id)
		copy := *old
		item.id = 7
		println(copy.id)
		f := fn [old] () int {
			return old.id
		}
		println(f())
		println(sizeof(old) == sizeof(voidptr))
	}
}
