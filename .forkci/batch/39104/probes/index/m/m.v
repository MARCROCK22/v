module m

const items = ['b', 'a']

struct Config {
	n int = items.index('a')
}

pub fn conf() string {
	return '${Config{}.n}'
}
