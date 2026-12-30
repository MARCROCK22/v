module m

const things = ['b', 'a']

struct Config {
	n int = things.index('a')
}

pub fn conf() string {
	return '${Config{}.n}'
}
