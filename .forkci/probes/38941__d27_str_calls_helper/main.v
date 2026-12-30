fn show[T](value T) string {
	return 'v${value}'
}

struct Tag {
	n int
}

fn (t Tag) text() string {
	return show(t.n)
}

fn (t Tag) str() string {
	return t.text()
}

fn main() {
	dump(Tag{1})
}
