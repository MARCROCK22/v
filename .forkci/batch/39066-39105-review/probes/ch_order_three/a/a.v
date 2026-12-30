module a

import b

pub const total = chan int{cap: 1}

fn init() {
	b.send(4)
	total <- b.read()
}
