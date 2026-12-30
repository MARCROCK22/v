module m

const items = 'abc'

struct Config {
	n string = items.to_upper()
}

pub fn conf() string {
	return '${Config{}.n}'
}
