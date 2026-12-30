@[heap]
struct Item {
mut:
	id int
}

fn main() {
	mut items := [&Item{1}, &Item{2}]
	for i, mut item in items {
		one := {
			'a': item
		}
		same := if i == 0 { item } else { items[1] }
		item.id += 10
		println((one['a'] or { panic('') }).id)
		println(same.id)
	}
}
