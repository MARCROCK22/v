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

fn name(a ?Animal) string {
	if a != none {
		if a is Dog {
			d := a
			return 'dog ${d.n}'
		}
	}
	return 'none'
}

fn main() {
	println(name(Animal(Dog{'rex'})))
	println(name(Animal(Cat{'tom', 3})))
}
