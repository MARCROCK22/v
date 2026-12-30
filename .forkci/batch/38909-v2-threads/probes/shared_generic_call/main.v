fn size[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	shared xs := [x]
	rlock xs {
		r := size(xs)
		println(r)
	}
}

fn main() {
	run(1)
	run('s')
}
