fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn even(n int) string {
	return if n == 0 { show(true) } else { odd(n - 1) }
}

fn odd(n int) string {
	return if n == 0 { show(false) } else { even(n - 1) }
}

fn (a V) == (b V) bool {
	return even(a.n) + a.n.str() == even(b.n) + b.n.str()
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
