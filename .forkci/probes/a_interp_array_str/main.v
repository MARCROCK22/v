fn show[T](value T) string {
	return 'show ${value}'
}

struct Inner {
	x int
}

struct V {
	n     int
	inner Inner
}

fn (i Inner) str() string {
	return show(i.x)
}

fn (a V) == (b V) bool {
	return '${[a.inner]}' == '${[b.inner]}'
}

fn main() {
	versions := [V{3, Inner{3}}, V{1, Inner{1}}]
	println(V{1, Inner{1}} in versions)
	println(V{2, Inner{2}} in versions)
}
