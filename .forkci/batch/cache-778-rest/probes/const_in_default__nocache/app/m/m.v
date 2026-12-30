module m

const items = [1, 2, 3]

struct Config {
	n int = items.clone().len + items.first()
}

pub fn conf() int {
	return Config{}.n
}
