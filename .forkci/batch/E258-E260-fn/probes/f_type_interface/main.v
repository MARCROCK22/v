interface Named {
	name() string
}

struct Cat {}

fn (c Cat) name() string {
	return 'cat'
}

fn find() ?Named {
	return none
}

fn main() {
	x := find() or { Named(Cat{}) }
	println(x.name())
}
