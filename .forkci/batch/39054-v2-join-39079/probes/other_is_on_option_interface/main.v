interface Animal {
	name string
}

struct Dog {
	name string
}

struct Cat {
	name string
}

fn kind(a ?Animal) string {
	if a != none {
		if a is Dog {
			return 'dog ${a.name}'
		}
		return 'no dog'
	}
	return 'none'
}

fn main() {
	println(kind(Animal(Dog{'rex'})))
	println(kind(Animal(Cat{'tom'})))
	println(kind(none))
}
