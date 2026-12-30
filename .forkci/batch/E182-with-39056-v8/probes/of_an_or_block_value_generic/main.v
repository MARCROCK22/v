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

fn run[A](ok bool, a A) {
	f := (maybe(ok) or { Host{3} }).tagged[A]
	println(f(a))
}

fn main() {
	run(true, 5)
	run(false, 5)
	run(true, 's')
	run(false, 's')
}
