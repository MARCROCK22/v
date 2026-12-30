const inc = count

struct Counter {
mut:
	n int
	items []int
}

fn count(mut c Counter) {
	c.n++
	c.items << c.n
}

fn main() {
	mut c := Counter{}
	inc(mut c)
	inc(mut c)
	println(c.items)
}
