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

fn kind(a ?Animal) string {
	if a != none {
		if a is Dog {
			return 'dog ${a.n}'
		}
		if a is Cat {
			return 'cat ${a.n} ${a.age}'
		} else if a is Fish {
			return 'fish ${a.n}'
		}
	}
	return 'none'
}

fn main() {
	println(kind(Animal(Dog{'rex'})))
	println(kind(Animal(Cat{'tom', 3})))
	println(kind(Animal(Fish{'nemo'})))
	println(kind(none))
}
