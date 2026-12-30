module m

const items = ['b', 'a']

struct Config[T] {
	value T
	n     int = items.first().len
}

pub fn conf() int {
	return Config[int]{}.n
}
