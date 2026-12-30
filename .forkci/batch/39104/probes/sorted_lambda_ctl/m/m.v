module m

const things = ['b', 'a']

struct Config {
	n []string = things.sorted(a < b)
}

pub fn conf() string {
	return '${Config{}.n}'
}
