module m

const items = ['b', 'a']

struct Config {
	n int = items.first().len
}

struct Outer {
	Config
}

pub fn conf() int {
	return Outer{}.n
}
