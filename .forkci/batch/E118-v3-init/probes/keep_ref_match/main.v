const size = 1
const act = match size {
	1 { swap }
	else { swap }
}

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
