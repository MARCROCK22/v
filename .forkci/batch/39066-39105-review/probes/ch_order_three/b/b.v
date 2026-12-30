module b

import c

const both = [c.queue, c.queue]!

pub fn send(n int) {
	both[0] <- n
}

pub fn read() int {
	return <-both[1]
}
