module m

const things = ['b', 'a']

struct Config {
	n int = things.first().len
}

pub fn conf() string {
	return '${Config{}.n}'
}
