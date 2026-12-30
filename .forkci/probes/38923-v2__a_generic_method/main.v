fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct P {}

fn (p P) text[T](x T) string {
	return 'p ${x}'
}

fn (a V) == (b V) bool {
	return P{}.text(a.n) == P{}.text(b.n)
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
