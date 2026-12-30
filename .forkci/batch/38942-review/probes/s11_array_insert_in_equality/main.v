struct V {
	n int
}

fn (a V) == (b V) bool {
	mut list := [1, 2]
	list.insert(0, a.n)
	list.delete(1)
	return list[0] == b.n
}

fn main() {
	println(V{1} in [V{1}])
	println(V{1} in [V{2}])
}
