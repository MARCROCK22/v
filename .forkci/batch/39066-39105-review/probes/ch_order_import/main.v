import m

struct Holder {
	q chan int
}

const own = Holder{m.queue}
const list = [m.queue, own.q]!

fn main() {
	own.q <- 5
	println(<-m.queue)
	list[1] <- 6
	println(<-list[0])
}
