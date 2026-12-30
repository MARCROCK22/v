module m

const items = ['b', 'a']

struct Config {
	n []string = items.sorted()
}

pub fn conf() string {
	return '${Config{}.n}'
}
