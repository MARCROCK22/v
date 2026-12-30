const inc = add_mut

struct Counter {
mut:
	n int
	items []int
}

fn add_mut(mut c Counter) {
	c.n = 9
}

fn main() {
	mut c := &Counter{}
	inc(mut c)
	println(c.n)
}
