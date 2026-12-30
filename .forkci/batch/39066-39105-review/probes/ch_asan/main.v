import m

const own = [m.queue, chan int{cap: 1}]!

fn main() {
	own[0] <- 3
	own[1] <- 4
	println(<-m.queue)
	println(<-own[1])
}
