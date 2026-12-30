import lib

interface Animal {
	size int
}

pub fn Animal.count() int {
	return 1
}

fn main() {
	println(lib.f())
	println(Animal.count())
}
