interface Named {
	name() string
}

struct Dog {}

fn (d Dog) name() string {
	return 'dog'
}

struct Cat {}

fn (c Cat) name() string {
	return 'cat'
}

fn main() {
	list := [Named(Dog{})]
	println((list[0] or { Named(Cat{}) }).name())
	println((list[1] or { Named(Cat{}) }).name())
}
