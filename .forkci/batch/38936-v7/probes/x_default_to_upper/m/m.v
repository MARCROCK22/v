module m

const items = 'own'

struct Config {
	n int = items.to_upper().len
}

pub fn conf() int {
	return Config{}.n
}

pub fn direct() int {
	return items.to_upper().len
}
