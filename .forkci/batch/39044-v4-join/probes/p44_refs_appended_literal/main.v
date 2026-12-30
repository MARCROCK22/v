@[heap]
struct Item {
mut:
	id int
}

fn main() {
	mut items := [&Item{1}, &Item{2}]
	mut kept := [][]&Item{}
	for mut item in items {
		kept << [item]
		item.id += 10
	}
	println(kept[0][0].id)
	println(kept[1][0].id)
}
