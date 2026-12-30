module m

const names = ['b', 'a']

struct Config {
	n int = names.first().len
}

pub fn conf() int {
	return Config{}.n
}
