struct Counter {
mut:
	n int
}

fn (mut c Counter) next() int {
	c.n++
	return c.n
}

fn main() {
	mut c := &Counter{}
	println(sizeof([4]u16{init: 3}))
	a := [4]int{init: c.next()}
	println(a[0])
	println(a[3])
	println(c.n)
}
