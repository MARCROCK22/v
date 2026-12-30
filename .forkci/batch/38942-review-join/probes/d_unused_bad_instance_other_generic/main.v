fn size[T](value T) int {
	return value.len
}

fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return size(a.n) == size(b.n)
}

fn main() {
	println(V{1}.n)
	println(show(1))
}
