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

fn has_name(a Animal) bool {
	if a is Dog {
		text := (a as Dog).str()
		return text.contains('rex')
	}
	return false
}

fn main() {
	println(has_name(Animal(Dog{'rex'})))
	println(has_name(Animal(Cat{'tom', 3})))
}
