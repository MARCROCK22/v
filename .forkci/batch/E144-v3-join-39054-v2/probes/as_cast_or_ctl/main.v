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

fn name(a ?Animal) string {
	b := a or { return 'none' }
	return (b as Dog).n
}

fn guard(a ?Animal) string {
	if b := a {
		return (b as Dog).n
	}
	return 'none'
}

fn main() {
	println(name(Animal(Dog{'rex'})))
	println(name(none))
	println(guard(Animal(Dog{'max'})))
	println(guard(none))
}
