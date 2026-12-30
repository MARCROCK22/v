module m

const items = ['b', 'a']

struct Config {
	n bool = items.any(it == 'a')
}

pub fn conf() string {
	return '${Config{}.n}'
}
