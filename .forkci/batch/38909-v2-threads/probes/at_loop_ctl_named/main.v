fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	ts := [spawn pair(x), spawn pair(x)]
	for t in ts {
		println(t.wait())
	}
}

fn main() {
	run(1)
	run('s')
}
