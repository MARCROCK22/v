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
	println(sizeof([sizeof(u32)]u16{init: 3}))
	a := [sizeof(u32)]int{init: c.next()}
	println(a[0])
	println(a[3])
	println(c.n)
}
