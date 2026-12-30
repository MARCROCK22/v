module m

const items = ['b', 'a']

struct Config {
	n []string = items.reverse()
}

pub fn conf() string {
	return '${Config{}.n}'
}
