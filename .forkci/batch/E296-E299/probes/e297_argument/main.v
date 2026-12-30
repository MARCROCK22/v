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

fn bark(d Dog) string {
	return '${d.n} barks'
}

fn sound(a ?Animal) string {
	if a != none && a is Dog {
		return bark(a)
	}
	return 'none'
}

fn main() {
	println(sound(Animal(Dog{'rex'})))
	println(sound(Animal(Cat{'tom', 3})))
}
