module m

const items = Conf{
	v: 3
}

struct Conf {
	v int
}

fn (c Conf) double() int {
	return c.v * 2
}

struct Config {
	n int = items.double()
}

pub fn conf() string {
	return '${Config{}.n}'
}
