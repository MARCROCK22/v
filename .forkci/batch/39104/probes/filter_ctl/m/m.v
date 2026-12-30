module m

const things = ['b', 'a']

struct Config {
	n []string = things.filter(it == 'a')
}

pub fn conf() string {
	return '${Config{}.n}'
}
