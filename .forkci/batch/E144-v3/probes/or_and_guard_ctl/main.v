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

fn copied(a ?Animal) string {
	b := a or { return 'none' }
	if b is Dog {
		return 'dog ${b.n}'
	}
	return 'no dog'
}

fn guard(a ?Animal) string {
	if b := a {
		return match b {
			Dog { 'dog ${b.n}' }
			else { 'no dog' }
		}
	}
	return 'none'
}

fn main() {
	println(copied(Animal(Dog{'rex'})))
	println(copied(Animal(Cat{'tom', 3})))
	println(copied(none))
	println(guard(Animal(Dog{'rex'})))
	println(guard(Animal(Cat{'tom', 3})))
	println(guard(none))
}
