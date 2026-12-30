module m

const things = 'abc'

struct Config {
	n string = things.to_upper()
}

pub fn conf() string {
	return '${Config{}.n}'
}
