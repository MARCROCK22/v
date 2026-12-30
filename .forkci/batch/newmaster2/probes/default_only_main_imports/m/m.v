module m

const items = ['b', 'a']

struct Config {
	n int = items.first().len
}

pub fn conf() int {
	return Config{}.n
}
