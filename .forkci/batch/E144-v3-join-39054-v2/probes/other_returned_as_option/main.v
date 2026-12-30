struct Dog {
	n string
}

struct Cat {
	n   string
	age int
}

interface Animal {
	n string
}

fn as_dog(a ?Animal) ?Dog {
	if a != none && a is Dog {
		return a
	}
	return none
}

fn main() {
	d := as_dog(Animal(Dog{'max'})) or { Dog{'?'} }
	println(d.n)
	e := as_dog(Animal(Cat{'tom', 3})) or { Dog{'?'} }
	println(e.n)
}
