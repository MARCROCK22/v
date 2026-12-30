fn double[T](x T) T {
	return x + x
}

fn run[T](x T) T {
	h := spawn double[T](x)
	f := fn [x] () T {
		inner := spawn double[T](x)
		return inner.wait()
	}
	return h.wait() + f()
}

fn main() {
	println(run('a'))
}
