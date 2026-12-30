module m

const items = ['b', 'a']

struct Config {
	n string = '${items.first()}!'
}

pub fn conf() string {
	return '${Config{}.n}'
}
