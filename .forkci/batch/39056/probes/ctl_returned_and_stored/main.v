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

struct Keep {
	f fn (string) string = unsafe { nil }
}

fn make(h Host) fn (string) string {
	return h.tagged[string]
}

fn main() {
	a := 's'
	h := Host{6}
	f := make(h)
	println(f(a))
	k := Keep{
		f: h.tagged[string]
	}
	println(k.f(a))
	list := [h.tagged[string], h.tagged[string]]
	println(list[1](a))
}
