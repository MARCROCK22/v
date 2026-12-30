struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}:${T.name}'
}

fn (h Host) kind[T]() string {
	return '${h.offset}/${T.name}'
}

fn (h Host) plain(x int) string {
	return '${h.offset}-${x}'
}

fn made(n int) Host {
	println('made')
	return Host{n}
}

fn maybe(ok bool) !Host {
	println('maybe')
	return if ok { Host{2} } else { error('no') }
}

fn call[T](f fn (T) string, x T) string {
	return f(x)
}

fn five[T](x T) T {
	println('five')
	return x
}

fn run[A](k int, a A) {
	println(call(made(2 + k).tagged[A], five(a)))
}

fn main() {
	run(0, 5)
	run(0, 's')
}
