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

fn call[T](f fn (T) string, x T) string {
	return f(x)
}

fn run(x ?Host, a int) {
	if x != none {
		println(call(x.tagged[int], a))
	}
}

fn main() {
	run(Host{2}, 5)
}
