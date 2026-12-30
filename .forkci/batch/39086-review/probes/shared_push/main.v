fn push[T](shared xs []T, x T) {
	lock xs {
		xs << x
	}
}

fn run[T](x T) {
	shared xs := [x]
	t := spawn push(shared xs, x)
	t.wait()
	rlock xs {
		println(xs)
	}
}

fn main() {
	run(1)
	run('s')
}
