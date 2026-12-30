module m

const items = ['b', 'a']

@[params]
pub struct Config {
pub:
	n int = items.first().len
}

pub fn conf(c Config) int {
	return c.n
}
