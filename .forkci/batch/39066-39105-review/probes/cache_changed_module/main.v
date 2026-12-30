import m

fn main() {
	m.queue <- 1
	println(<-m.queue)
	println(m.queue.cap)
	println(m.back)
}
