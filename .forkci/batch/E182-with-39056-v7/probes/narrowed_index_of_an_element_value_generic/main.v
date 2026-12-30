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

fn run[A](x ?int, a A) {
	hosts := [Host{1}, Host{2}]
	if x != none {
		f := hosts[x].tagged[A]
		println(f(a))
	}
}

fn main() {
	run(1, 5)
	run(1, 's')
}
