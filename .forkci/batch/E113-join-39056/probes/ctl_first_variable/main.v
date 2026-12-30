struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

fn (h Host) count[T](xs []T) int {
	return xs.len + h.offset
}

fn (h Host) same[T](x T) T {
	return x
}

fn run(a string) {
	h := Host{3}
	xs := [a, a]
	m := h.first[string]
	println(m(xs))
}

fn main() {
	run('s')
}
