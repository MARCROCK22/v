module m

const items = ['b', 'a']

struct Config {
	n []string = items.clone()
}

pub fn conf() string {
	return '${Config{}.n}'
}
