module m

const items = ['b', 'a']

struct Config {
	n string = items.reverse().first().to_upper()
}

pub fn conf() string {
	return '${Config{}.n}'
}
