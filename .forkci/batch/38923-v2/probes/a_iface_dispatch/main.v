fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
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

fn text_of(x Named) string {
	return x.text()
}

fn (a V) == (b V) bool {
	return text_of(Tag{a.n}) == text_of(Tag{b.n})
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
