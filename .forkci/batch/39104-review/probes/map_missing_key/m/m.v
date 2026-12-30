module m

const items = ['b', 'a']

struct Config {
	n int = items.first().len
}

pub fn conf() int {
	by_name := map[string]Config{}
	return by_name['x'].n
}
