@[generated]
module main

interface Named {
	name() string
}

struct generic {
	n int
}

fn (g generic) name() string {
	return 'generic ${g.n}'
}

struct Cat {}

fn (c Cat) name() string {
	return 'cat'
}

fn named[T](x T) string {
	n := Named(x)
	return n.name()
}

fn main() {
	println(named(generic{2}))
	println(named(Cat{}))
}
