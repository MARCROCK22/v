module m

pub const queue = chan int{cap: 2}

fn init() {
	queue <- 1
}
