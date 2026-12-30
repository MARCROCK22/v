module m

const items = ['b', 'a']

struct Config {
	n int = items.clone().len + items.first().len
}

pub fn conf() int {
	return Config{}.n
}

pub fn direct() int {
	return items.clone().len + items.first().len
}
