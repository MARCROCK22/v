struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Inner {
	items Items
}

fn (h Inner) str() string {
	return 'i${h.items[0]}'
}

struct V {
	inner Inner
}

fn (a V) == (b V) bool {
	return '${a.inner}' == '${b.inner}'
}

fn main() {
	println(V{Inner{Items{[1]}}} in [V{Inner{Items{[1]}}}])
	println(V{Inner{Items{[1]}}} in [V{Inner{Items{[2]}}}])
}
