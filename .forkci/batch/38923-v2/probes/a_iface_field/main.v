fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
	x Named
}

interface Named {
	text() string
}

struct Tag {
	n int
}

fn (t Tag) text() string {
	return show(t.n)
}

fn (a V) == (b V) bool {
	return a.x.text() == b.x.text()
}

fn main() {
	versions := [V{3, Tag{3}}, V{1, Tag{1}}]
	println(V{1, Tag{1}} in versions)
	println(V{2, Tag{2}} in versions)
}
