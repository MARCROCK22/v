module main

struct Conf {
	n int
}

fn (c Conf) total() int {
	return c.n
}

const conf = Conf{
	n: 7
}

struct Box {
	v int = conf.n
	w int = conf.total()
}
