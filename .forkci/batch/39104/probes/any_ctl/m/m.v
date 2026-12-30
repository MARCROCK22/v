module m

const things = ['b', 'a']

struct Config {
	n bool = things.any(it == 'a')
}

pub fn conf() string {
	return '${Config{}.n}'
}
