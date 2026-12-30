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

const x = find() or { Named(Cat{}) }

fn main() {
	println(x.name())
}
