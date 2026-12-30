module m

const things = ['b', 'a']

struct Config {
	n string = things.reverse().first().to_upper()
}

pub fn conf() string {
	return '${Config{}.n}'
}
