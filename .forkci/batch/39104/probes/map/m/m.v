module m

const items = ['b', 'a']

struct Config {
	n []int = items.map(it.len)
}

pub fn conf() string {
	return '${Config{}.n}'
}
