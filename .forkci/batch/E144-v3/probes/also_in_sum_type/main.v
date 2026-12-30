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

type Pet = Cat | Dog

fn kind(a ?Animal) string {
	if a != none {
		if a is Dog {
			return 'dog ${a.n}'
		}
		return match a {
			Cat { 'cat ${a.age}' }
			else { 'other' }
		}
	}
	return 'none'
}

fn pet(p ?Pet) string {
	if p != none {
		if p is Dog {
			return 'pet dog ${p.n}'
		}
		return 'pet cat'
	}
	return 'none'
}

fn main() {
	println(kind(Animal(Dog{'rex'})))
	println(kind(Animal(Cat{'tom', 3})))
	println(pet(Pet(Dog{'max'})))
	println(pet(Pet(Cat{'tom', 3})))
}
