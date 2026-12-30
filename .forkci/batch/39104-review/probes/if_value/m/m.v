module m

const items = ['b', 'a']

struct Config {
	n int = if items.first() == 'b' { 1 } else { 2 }
}

pub fn conf() int {
	return Config{}.n
}
