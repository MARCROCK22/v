@[generated]
module main

interface generic {
	name() string
}

struct Cat {}

fn (c Cat) name() string {
	return 'cat'
}

fn pick() generic {
	return Cat{}
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(pick()).name())
	println(id([pick()]).len)
}
