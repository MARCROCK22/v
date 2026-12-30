type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

struct Counter {
mut:
	n int
}

fn (mut c Counter) next() int {
	c.n++
	return c.n
}

fn main() {
	mut counter := Counter{}
	queue := Jobs{cap: counter.next()}
	println(capacity(queue))
	println(counter.n)
}
