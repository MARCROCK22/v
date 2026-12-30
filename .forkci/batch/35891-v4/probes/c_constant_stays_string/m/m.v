module m

const items = 'own'

struct Config {
	n int = items.clone().len + items.to_upper().count('O')
}

pub fn n() int {
	return items.clone().len + items.to_upper().count('O')
}

pub fn gen[T](v T) int {
	return items.clone().len + items.to_upper().count('O')
}

pub fn conf() int {
	return Config{}.n
}
