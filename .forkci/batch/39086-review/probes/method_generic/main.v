struct Host {
	n int
}

fn (h Host) pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	h := Host{2}
	t := spawn h.pair(x)
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
