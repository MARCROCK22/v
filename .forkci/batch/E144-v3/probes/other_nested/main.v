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
			if a is Cat {
				return 'dog and cat'
			}
			if a is Dog {
				return 'dog twice ${a.n}'
			}
			return 'dog once'
		}
		if a is Cat {
			return match a {
				Dog { 'match dog' }
				Cat { 'match cat ${a.age}' }
				else { 'match other' }
			}
		}
		return 'other'
	}
	return 'none'
}

fn main() {
	println(kind(Animal(Dog{'rex'})))
	println(kind(Animal(Cat{'tom', 3})))
	println(kind(Animal(Fish{'nemo'})))
}
