module m

const items = {'k': 1}

struct Config {
	n int = items.clone().len + items.keys().len
}

pub fn n() int {
	return items.clone().len + items.keys().len
}

pub fn gen[T](v T) int {
	return items.clone().len + items.keys().len
}

pub fn conf() int {
	return Config{}.n
}
