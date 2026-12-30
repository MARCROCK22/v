fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (parts []V) text() string {
	return show(parts[0].n)
}

fn (a V) == (b V) bool {
	return [a].text() == [b].text()
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
