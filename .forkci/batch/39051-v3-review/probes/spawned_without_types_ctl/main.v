fn double[T](x T) T {
	return x + x
}

struct Job {
	handle thread int
}

fn main() {
	h := spawn double[int](4)
	println(h.wait() + 1)
	job := Job{spawn double[int](3)}
	println(job.handle.wait())
	mut list := [spawn double[int](1), spawn double[int](2)]
	list << spawn double[int](5)
	for t in list {
		println(t.wait())
	}
	mut more := []thread int{}
	more << spawn double[int](6)
	println(more.wait())
}
