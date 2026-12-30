module m

const things = ['b', 'a']

struct Config {
	n []int = things.map(it.len)
}

pub fn conf() string {
	return '${Config{}.n}'
}
