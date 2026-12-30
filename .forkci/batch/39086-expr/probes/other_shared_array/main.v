fn run[T](x T) {
	shared a := [x]
	lock a {
		a << x
	}
	rlock a {
		println(a)
		println(a.len)
	}
}

fn main() {
	run(1)
	run('s')
}
