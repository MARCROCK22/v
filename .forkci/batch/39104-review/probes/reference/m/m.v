module m

const items = ['b', 'a']

struct Config {
	n int = items.first().len
}

pub fn conf() int {
	c := &Config{}
	return c.n
}
