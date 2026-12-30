module m

const items = ['b', 'a']

struct Config {
	n string = items.last()
}

pub fn conf() string {
	return '${Config{}.n}'
}
