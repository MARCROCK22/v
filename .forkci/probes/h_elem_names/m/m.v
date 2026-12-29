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

const it = 50
const a = 60
const b = 70

pub struct Box {
pub:
	v []int = items.sorted(a < b).map(it + 1)
}
