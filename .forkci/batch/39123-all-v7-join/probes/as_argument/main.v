struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

fn (h &Host) by_ref[T](x T) string {
	return '${h.offset}&${x}'
}

fn (mut h Host) add[T](xs []T) int {
	h.offset += xs.len
	return h.offset
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

fn apply[A](f fn ([]A) A, xs []A) A {
	return f(xs)
}

fn run[A](a A) {
	h := Host{}
	r := apply(h.first[A], [a, a])
	println(r)
}

fn main() {
	run(1.5)
	run('s')
}
