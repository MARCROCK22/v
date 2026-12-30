interface Animal {
	name string
}

struct Dog {
	name string
}

fn show(a ?Animal) {
	if a != none {
		match a {
			Dog { println('dog ${a.name}') }
			else { println('other') }
		}
	}
}

fn main() {
	show(Animal(Dog{'rex'}))
}
