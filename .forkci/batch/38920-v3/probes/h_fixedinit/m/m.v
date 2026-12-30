module m

const items = [1, 2, 3]

const conf = Conf{
	n: 7
}

pub struct Conf {
pub:
	n int
}

pub fn (c Conf) total() int {
	return c.n
}

pub struct Box {
pub:
	v [2]int = [2]int{init: items.len}
}
