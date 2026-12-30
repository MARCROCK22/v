module m

const things = ['b', 'a']

struct Config {
	n []string = things.clone()
}

pub fn conf() string {
	return '${Config{}.n}'
}
