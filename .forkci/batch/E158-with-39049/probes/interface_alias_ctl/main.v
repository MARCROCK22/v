import units

interface Loud {
	shout() string
}

struct Dog {}

fn (d Dog) shout() string {
	return 'wau'
}

type MyDegree = Loud

fn main() {
	println(units.call(MyDegree(Dog{})))
}
