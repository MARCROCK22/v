import units

struct Box {
	key  int
	size int
}

fn main() {
	println(units.same(Box{1, 1}, Box{1, 1}))
	println(units.same(Box{1, 1}, Box{1, 2}))
}
