module m

const items = ['b', 'a']

fn twice(s string) string {
	return s + s
}

struct Config {
	s string = twice(items.first())
}

pub fn conf() string {
	return Config{}.s
}
