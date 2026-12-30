import units

interface Loud {
	shout() string
}

struct Dog {}

fn (d Dog) shout() string {
	return 'wau'
}

type Degree = Loud

fn main() {
	println(units.call(Degree(Dog{})))
}
