fn double[T](x T) T {
	return x + x
}

struct Job {
	handle thread int
}

fn main() {
	h := spawn double(4)
	println(h.wait() + 1)
	job := Job{spawn double(3)}
	println(job.handle.wait())
	mut list := [spawn double(1), spawn double(2)]
	list << spawn double(5)
	for t in list {
		println(t.wait())
	}
	mut more := []thread int{}
	more << spawn double(6)
	println(more.wait())
}
