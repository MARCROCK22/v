fn double[T](x T) T {
	return x + x
}

struct Job[T] {
	handle thread T
}

fn hold[X](x X) X {
	return x
}

fn job[T](x T) Job[T] {
	return Job[T]{hold(spawn double[T](x))}
}

fn result[T](j Job[T]) T {
	h := hold(j.handle)
	return h.wait()
}

fn main() {
	println(result(job('a')))
}
