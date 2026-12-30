struct Job[T] {
	handle thread T
}

fn same[T](x T) T {
	return x
}

fn main() {
	job := Job[int]{
		handle: spawn same[int](3)
	}
	println(job.handle.wait())
}
