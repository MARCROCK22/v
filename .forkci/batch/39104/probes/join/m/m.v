module m

const items = ['b', 'a']

struct Config {
	n string = items.join('-')
}

pub fn conf() string {
	return '${Config{}.n}'
}
