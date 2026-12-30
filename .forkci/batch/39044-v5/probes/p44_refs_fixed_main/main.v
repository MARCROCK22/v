@[heap]
struct Item {
mut:
	id int
}

fn main() {
	mut items := [&Item{1}, &Item{2}]
	for mut item in items {
		one := [item]!
		item.id += 10
		println(one[0].id)
	}
}
