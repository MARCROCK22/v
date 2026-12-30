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
	if a != none && a is Swimmer {
		return a.swim()
	}
	return 'no'
}

fn main() {
	println(swim(Animal(Dog{'rex'})))
	println(swim(Animal(Cat{'tom'})))
}
