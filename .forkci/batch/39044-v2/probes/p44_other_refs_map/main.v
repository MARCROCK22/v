@[heap]
struct Item {
mut:
	id int
}

fn main() {
	mut items := [&Item{1}, &Item{2}]
	for mut item in items {
		one := {
			'a': item
		}
		item.id += 10
		println((one['a'] or { panic('') }).id)
	}
}
