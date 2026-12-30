module m

const things = {
	'k': 1
}

struct Config {
	n []string = things.keys()
}

pub fn conf() string {
	return '${Config{}.n}'
}
