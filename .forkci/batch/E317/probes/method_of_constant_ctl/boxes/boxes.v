module boxes

import sizes

const size = 6

struct Conf {
	k int
}

fn (c Conf) times(n int) int {
	return c.k * n
}

const conf = Conf{3}

pub struct Box {
pub:
	n int = conf.times(size)
}
