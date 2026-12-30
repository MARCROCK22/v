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

fn kind[T](a T, o ?Animal) string {
	if o != none {
		if o is Dog {
			return '${a} dog ${o.n}'
		}
		return match o {
			Cat { '${a} cat ${o.age}' }
			else { '${a} other' }
		}
	}
	return '${a} none'
}

struct Box[T] {
	tag T
	pet ?Animal
}

fn (b Box[T]) kind() string {
	if b.pet != none && b.pet is Dog {
		return '${b.tag} ${b.pet.n}'
	}
	return '${b.tag} no dog'
}

fn main() {
	println(kind(1, Animal(Dog{'rex'})))
	println(kind('s', Animal(Cat{'tom', 3})))
	println(Box[int]{2, Animal(Dog{'max'})}.kind())
	println(Box[string]{'t', Animal(Cat{'tom', 3})}.kind())
}
