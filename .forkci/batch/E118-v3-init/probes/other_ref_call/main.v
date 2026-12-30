const inc = pick()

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

fn pick() fn (mut &Counter) {
	return swap
}

fn main() {
	mut c := &Counter{}
	inc(mut c)
	println(c.n)
}
