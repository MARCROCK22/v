fn double[T](x T) T {
	return x + x
}

fn log[T](x T) {
	println(x)
}

struct Job[T] {
	handle T
}

fn hold[T](handle T) Job[T] {
	return Job[T]{handle}
}

fn run[T](x T) {
	job := hold(spawn log(x))
	job.handle.wait()
}

fn main() {
	h := spawn log('a')
	h.wait()
	run('b')
}
