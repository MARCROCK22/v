module m

const items = [7, 8]

struct Config {
	n int = items.first()
}

pub fn conf() int {
	return Config{}.n
}

pub fn direct() int {
	return items.first()
}
