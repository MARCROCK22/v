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

fn age(a ?Animal) int {
	if a != none {
		return (a as Cat).age
	}
	return -1
}

fn main() {
	println(age(Animal(Cat{'tom', 3})))
	println(age(Animal(Dog{'rex'})))
}
