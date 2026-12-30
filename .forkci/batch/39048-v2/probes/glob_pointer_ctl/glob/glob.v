@[has_globals]
module glob

pub struct Conf {
pub mut:
	size  int
	words []string
}

pub fn (c Conf) double() int {
	return c.size * 2
}

pub __global (
	level = 4
	conf  = Conf{
		size:  3
		words: ['a', 'bc']
	}
	table map[string]int
	bare  Conf
	grow  fn (int) int = add_ten
)

fn init() {
	table['a'] = 5
}

fn add_ten(n int) int {
	return n + 10
}
