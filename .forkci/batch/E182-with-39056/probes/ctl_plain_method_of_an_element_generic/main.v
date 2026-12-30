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

fn run[A](k int, a A) {
	hosts := [Host{2}]
	f := hosts[k].plain
	println(f(4))
	println(a)
}

fn main() {
	run(0, 5)
	run(0, 's')
}
