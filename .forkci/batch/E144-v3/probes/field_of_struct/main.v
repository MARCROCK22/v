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

struct Home {
	name string
	pet  ?Animal
}

struct Street {
	home Home
}

fn pet(h Home) string {
	if h.pet != none {
		if h.pet is Cat {
			return 'cat ${h.pet.n} ${h.pet.age}'
		}
		return match h.pet {
			Dog { 'dog ${h.pet.n}' }
			else { 'other' }
		}
	}
	return 'none'
}

fn deep(s &Street) string {
	if s.home.pet != none && s.home.pet is Dog {
		return s.home.pet.n
	}
	return 'no dog'
}

fn main() {
	println(pet(Home{'a', Animal(Dog{'rex'})}))
	println(pet(Home{'b', Animal(Cat{'tom', 3})}))
	println(pet(Home{'c', Animal(Fish{'nemo'})}))
	println(deep(&Street{Home{'d', Animal(Dog{'max'})}}))
	println(deep(&Street{Home{'e', Animal(Cat{'tom', 3})}}))
	println(pet(Home{ name: 'f' }))
	println(deep(&Street{Home{ name: 'g' }}))
}
