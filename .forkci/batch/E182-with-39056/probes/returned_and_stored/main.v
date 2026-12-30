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

struct Keep[A] {
	f fn (A) string = unsafe { nil }
}

fn make[A](h Host) fn (A) string {
	return h.tagged[A]
}

fn run[A](a A) {
	h := Host{6}
	f := make[A](h)
	println(f(a))
	k := Keep[A]{
		f: h.tagged[A]
	}
	println(k.f(a))
	list := [h.tagged[A], h.tagged[A]]
	println(list[1](a))
}

fn main() {
	run(1.5)
	run('s')
}
