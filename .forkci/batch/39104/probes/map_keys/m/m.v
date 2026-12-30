module m

const items = {
	'k': 1
}

struct Config {
	n []string = items.keys()
}

pub fn conf() string {
	return '${Config{}.n}'
}
