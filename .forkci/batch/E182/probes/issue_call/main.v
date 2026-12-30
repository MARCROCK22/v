struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

type Any = Host | int

fn show(x Any) {
	if x is Host {
		println(x.tagged[int](5))
	}
}

fn main() {
	show(Host{2})
}
