module m

const items = twice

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

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	v int = items(2)
}
