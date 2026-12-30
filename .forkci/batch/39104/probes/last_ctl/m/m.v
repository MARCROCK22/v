module m

const things = ['b', 'a']

struct Config {
	n string = things.last()
}

pub fn conf() string {
	return '${Config{}.n}'
}
