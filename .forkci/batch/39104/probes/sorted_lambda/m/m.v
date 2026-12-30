module m

const items = ['b', 'a']

struct Config {
	n []string = items.sorted(a < b)
}

pub fn conf() string {
	return '${Config{}.n}'
}
