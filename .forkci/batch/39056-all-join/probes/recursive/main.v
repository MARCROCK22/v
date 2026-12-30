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

fn (h Host) down[T](x T, n int) int {
	if n == 0 {
		return 0
	}
	f := h.down[T]
	return 1 + f(x, n - 1)
}

fn run[A](a A) {
	h := Host{}
	f := h.down[A]
	println(f(a, 3))
}

fn main() {
	run(1.5)
	run('s')
}
