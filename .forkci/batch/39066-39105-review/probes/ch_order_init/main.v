import m

fn init() {
	m.queue <- 2
}

fn main() {
	println(<-m.queue)
	println(<-m.queue)
}
