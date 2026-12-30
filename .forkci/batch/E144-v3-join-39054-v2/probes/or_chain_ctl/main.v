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

fn no_dog(a Animal) bool {
	return a !is Dog
}

fn dog_or_nothing(a Animal) bool {
	return a is Dog
}

fn main() {
	for a in [Animal(Dog{'rex'}), Animal(Cat{'tom', 3})] {
		println('${no_dog(a)} ${dog_or_nothing(a)}')
	}
}
