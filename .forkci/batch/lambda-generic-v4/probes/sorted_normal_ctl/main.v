fn same[U](x U) U {
	return x
}

fn run(x string) {
	println([x, x + x].sorted(same(a) > same(b)))
}

fn main() {
	run('s')
}
