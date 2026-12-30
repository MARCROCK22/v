fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

const table = build()

fn build() []string {
	return [show(0), show(1), show(2), show(3)]
}

fn (a V) == (b V) bool {
	return table[a.n] == table[b.n]
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
