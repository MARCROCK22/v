const act = swap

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

fn main() {
	mut c := &Counter{}
	t := spawn act(mut c)
	t.wait()
	println(c.n)
}
