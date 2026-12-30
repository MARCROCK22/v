interface Animal {
	n string
}

interface Swimmer {
	n string
	swim() string
}

struct Dog {
	n string
}

fn (d Dog) swim() string {
	return '${d.n} swims'
}

struct Cat {
	n string
}

fn swim(a ?Animal) string {
	if a != none {
		return match a {
			Swimmer { a.swim() }
			else { 'no' }
		}
	}
	return 'none'
}

fn main() {
	println(swim(Animal(Dog{'rex'})))
	println(swim(Animal(Cat{'tom'})))
}
