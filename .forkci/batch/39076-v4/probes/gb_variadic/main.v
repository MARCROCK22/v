fn count[T](all ...T) string {
	return '${T.name} ${all.len}'
}

fn run[T](o ?T) {
	if o != none {
		println(count(o, o))
		println(count(o))
	}
}

fn plain(o ?int) {
	if o != none {
		println(count(o, o))
		println(count(o))
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
