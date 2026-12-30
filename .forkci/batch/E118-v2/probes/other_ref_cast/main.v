type Swap = fn (mut c &Counter)

const act = Swap(swap)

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
	act(mut c)
	println(c.n)
}
