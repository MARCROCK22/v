struct Job[T] {
	handle thread []T
}

fn twice[T](x T) []T {
	return [x, x]
}

fn main() {
	job := Job[int]{
		handle: spawn twice[int](3)
	}
	println(job.handle.wait())
}
