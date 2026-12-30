module m

import items

struct Config {
	n string = items.first()
}

pub fn conf() string {
	return Config{}.n
}
