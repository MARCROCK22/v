struct Counter {
mut:
	n int
	items []int
}

fn add_mut(mut c Counter) {
	c.n = 9
}

fn main() {
	inc := add_mut
	mut c := &Counter{}
	inc(mut c)
	println(c.n)
}
