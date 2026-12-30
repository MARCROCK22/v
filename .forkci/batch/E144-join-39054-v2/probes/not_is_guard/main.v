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

fn name(a ?Animal) string {
	if a == none {
		return 'none'
	}
	if a !is Dog {
		return 'no dog ${a.n}'
	}
	return 'dog ${a.n}'
}

fn asserted(a ?Animal) string {
	assert a != none
	assert a is Dog
	return a.n
}

fn not_is_else(a ?Animal) string {
	if a != none {
		if a !is Dog {
			return 'no dog'
		} else {
			return a.n
		}
	}
	return 'none'
}

fn main() {
	println(name(Animal(Dog{'rex'})))
	println(name(Animal(Cat{'tom', 3})))
	println(name(none))
	println(asserted(Animal(Dog{'max'})))
	println(not_is_else(Animal(Dog{'bo'})))
	println(not_is_else(Animal(Cat{'tom', 3})))
}
