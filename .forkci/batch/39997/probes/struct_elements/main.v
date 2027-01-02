struct Item {
	id   int
	name string
}

struct CustomEq {
	id  int
	tag string
}

fn (a CustomEq) == (b CustomEq) bool {
	return a.id == b.id
}

fn main() {
	items := [Item{1, 'one'}, Item{2, 'two'}, Item{1, 'one'}]!
	println(items.index(Item{2, 'tw' + 'o'}))
	println(items.last_index(Item{1, 'o' + 'ne'}))
	println(items.contains(Item{2, 'tw' + 'o'}))
	println(items.contains(Item{2, 'other'}))

	customs := [CustomEq{1, 'a'}, CustomEq{2, 'b'}, CustomEq{1, 'c'}]!
	println(customs.index(CustomEq{2, 'z'}))
	println(customs.last_index(CustomEq{1, 'z'}))
	println(customs.contains(CustomEq{2, 'z'}))
	println(customs.contains(CustomEq{9, 'a'}))
}
