module m

const things = Conf{
	v: 3
}

struct Conf {
	v int
}

fn (c Conf) double() int {
	return c.v * 2
}

struct Config {
	n int = things.double()
}

pub fn conf() string {
	return '${Config{}.n}'
}
