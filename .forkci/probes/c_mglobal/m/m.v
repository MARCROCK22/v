module m

const items = [1, 2, 3]
const text = 'abc'
const conf = Conf{
	n:   7
	sub: Sub{
		x: 9
	}
}
const table = {
	'a': 1
}
const fixed = [4, 5]!
const limit = 6

pub struct Sub {
pub:
	x int
}

pub struct Conf {
pub:
	n   int
	sub Sub
}

pub fn (c Conf) total() int {
	return c.n + c.sub.x
}

pub fn sum(xs []int) int {
	mut n := 0
	for x in xs {
		n += x
	}
	return n
}

__global gitems = [1, 2, 3]

pub struct GB {
pub:
	n int = gitems.len
	c []int = gitems.clone()
}
