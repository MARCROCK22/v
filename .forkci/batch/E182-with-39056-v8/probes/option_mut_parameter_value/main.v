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

fn show(mut x ?Host) {
	if x != none {
		f := x.tagged[int]
		println(f(5))
	}
}

fn run(v Host, a int) {
	mut o := ?Host(v)
	show(mut o)
	println(a)
}

fn main() {
	run(Host{2}, 5)
}
