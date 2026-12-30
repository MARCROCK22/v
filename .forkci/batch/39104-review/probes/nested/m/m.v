module m

const items = ['b', 'a']

struct Config {
	n int = items.first().len
}

struct Outer {
	config Config
}

pub fn conf() int {
	return Outer{}.config.n
}
