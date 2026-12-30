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
		return match a {
			Dog { 'dog ${a.name}' }
			Cat { 'cat ${a.name}' }
			else { 'other' }
		}
	}
	return 'none'
}

fn main() {
	println(kind(Animal(Dog{'rex'})))
	println(kind(Animal(Cat{'tom'})))
	println(kind(none))
}
