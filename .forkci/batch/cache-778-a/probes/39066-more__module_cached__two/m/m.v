module m

pub const queue = chan int{cap: 2}

pub fn send(n int) {
	queue <- n
}
