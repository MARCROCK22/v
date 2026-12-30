const act = same(swap)

struct Counter {
mut:
	n int
	items []int
}

fn swap(mut c &Counter) {
	c = &Counter{
		n: 5
	}
}

fn same[T](v T) T {
	return v
}

fn main() {
	mut c := &Counter{}
	act(mut c)
	println(c.n)
}
