@[heap]
struct Item {
mut:
	id int
}

fn main() {
	mut items := [&Item{1}, &Item{2}]
	for mut item in items {
		l := []&Item{len: 2, init: item}
		item.id += 10
		println(l[1].id)
	}
}
