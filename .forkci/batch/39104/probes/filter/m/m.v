module m

const items = ['b', 'a']

struct Config {
	n []string = items.filter(it == 'a')
}

pub fn conf() string {
	return '${Config{}.n}'
}
