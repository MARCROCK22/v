module m

const things = ['b', 'a']

struct Config {
	n []string = things.reverse()
}

pub fn conf() string {
	return '${Config{}.n}'
}
