module m

const things = ['b', 'a']

struct Config {
	n bool = things.contains('a')
}

pub fn conf() string {
	return '${Config{}.n}'
}
