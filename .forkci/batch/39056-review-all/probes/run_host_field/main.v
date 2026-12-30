struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

fn (h Host) same[T](x T) T {
	return x
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

fn (h Host) many[T](x T) []T {
	return [x, x]
}

fn (h Host) maybe[T](x T, ok bool) ?T {
	return if ok { x } else { none }
}

fn (h &Host) kind[T]() string {
	return T.name
}

struct Keep {
mut:
	f fn () string = unsafe { nil }
}

struct KeepOf[A] {
	f fn (A) A = unsafe { nil }
}

fn run[A](a A) {
	h := Host{3}
	p := &h
	mut k := Keep{
		f: p.kind[A]
	}
	println(k.f())
	k.f = p.kind[int]
	println(k.f())
	j := KeepOf[A]{
		f: h.same[A]
	}
	println(j.f(a))
}

fn main() {
	run(1.5)
	run('s')
}
