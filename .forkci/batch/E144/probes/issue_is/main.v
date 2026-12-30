interface Animal {
	name string
}

struct Dog {
	name string
}

fn show(a ?Animal) {
	if a != none {
		if a is Dog {
			println('dog ${a.name}')
		}
	}
}

fn main() {
	show(Animal(Dog{'rex'}))
}
