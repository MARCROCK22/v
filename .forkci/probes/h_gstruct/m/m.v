module m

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

pub struct Box[T] {
pub:
	v int = conf.n
	w int = conf.total()
	x T
}
