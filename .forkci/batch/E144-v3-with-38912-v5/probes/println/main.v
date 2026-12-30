import os

struct Dog {
	n string
}

struct Cat {
	n   string
	age int
}

struct Fish {
	n string
}

interface Animal {
	n string
}

struct Bird {
	n string
}

fn (b Bird) str() string {
	return 'bird ${b.n}'
}

fn plain(a Animal) {
	if a is Dog {
		println(a)
	}
	if a is Bird {
		println(a)
	}
	println(a)
}

fn option(a ?Animal) {
	if a != none {
		if a is Dog {
			println(a)
		}
		if a is Bird {
			println(a)
		}
		println(a)
	}
}

fn main() {
	for a in [Animal(Dog{'rex'}), Animal(&Dog{'max'}), Animal(Bird{'tweety'}), Animal(&Bird{'woody'})] {
		if os.args[1] == 'plain' {
			plain(a)
		} else {
			option(a)
		}
	}
}
