module m

const items = ['b', 'a']

struct Config {
	n int
}

pub fn conf() int {
	return Config{
		n: items.first().len
	}.n
}
