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
		if a is Swimmer {
			return a.swim()
		}
		return '${a.n} drowns'
	}
	return 'none'
}

fn by_match(a ?Animal) string {
	if a != none {
		return match a {
			Swimmer { a.swim() }
			else { 'no swimmer' }
		}
	}
	return 'none'
}

fn main() {
	println(swim(Animal(Dog{'rex'})))
	println(swim(Animal(Cat{'tom'})))
	println(by_match(Animal(Dog{'rex'})))
	println(by_match(Animal(Cat{'tom'})))
}
