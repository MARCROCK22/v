module m

const items = ['b', 'a']

struct Config {
	n bool = items.contains('a')
}

pub fn conf() string {
	return '${Config{}.n}'
}
