module m

const items = ['b', 'a']

struct Config {
	n int = items.first().len
}

const config = Config{}

pub fn conf() int {
	return config.n
}
