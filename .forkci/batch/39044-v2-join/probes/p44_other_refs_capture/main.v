@[heap]
struct Item {
mut:
	id int
}

fn main() {
	mut items := [&Item{1}]
	for mut item in items {
		l := fn [item] () []&Item {
			return [item]
		}
		item.id = 5
		println(l()[0].id)
	}
}
