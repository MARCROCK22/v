module m

const items = ['b', 'a']

struct Config {
	n int = items.clone().len + items.first().len
}

pub fn n() int {
	return items.clone().len + items.first().len
}

pub fn gen[T](v T) int {
	return items.clone().len + items.first().len
}

pub fn conf() int {
	return Config{}.n
}
