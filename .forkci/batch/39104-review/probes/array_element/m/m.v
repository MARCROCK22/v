module m

const items = ['b', 'a']

struct Config {
	n int = items.first().len
}

pub fn conf() int {
	list := []Config{len: 2}
	return list[1].n
}
