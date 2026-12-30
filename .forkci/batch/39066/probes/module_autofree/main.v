import m

fn main() {
	m.send(3)
	m.queue <- 4
	println(<-m.queue)
	println(<-m.queue)
}
