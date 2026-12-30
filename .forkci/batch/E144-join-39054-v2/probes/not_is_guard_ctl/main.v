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

fn name(a Animal) string {
	if a !is Dog {
		return 'no dog ${a.n}'
	}
	return 'dog ${a.n}'
}

fn asserted(a Animal) string {
	assert true
	assert a is Dog
	return a.n
}

fn not_is_else(a Animal) string {
	if true {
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
	println(asserted(Animal(Dog{'max'})))
	println(not_is_else(Animal(Dog{'bo'})))
	println(not_is_else(Animal(Cat{'tom', 3})))
}
