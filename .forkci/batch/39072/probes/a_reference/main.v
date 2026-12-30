type Items = []&Item

struct Item {
	size int
}

fn main() {
	mut a := Items([&Item{3}, &Item{4}])
	println(a.last().size + 1)
	println(a.clone()[0].size + 1)
}
