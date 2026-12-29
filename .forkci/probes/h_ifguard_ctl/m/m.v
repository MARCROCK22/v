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

fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Box {
pub:
	v int = if x := find(items.len) { x + conf.n } else { conf.total() }
}
