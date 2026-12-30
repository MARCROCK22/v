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
	d := as_dog(Animal(Dog{'rex'})) or { Dog{'none'} }
	println(d.n)
	c := as_dog(Animal(Cat{'tom', 3})) or { Dog{'none'} }
	println(c.n)
}
