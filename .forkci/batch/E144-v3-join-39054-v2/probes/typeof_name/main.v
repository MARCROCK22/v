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
			return typeof(a).name
		}
	}
	return 'none'
}

fn plain(a Animal) string {
	if a is Dog {
		return typeof(a).name
	}
	return 'none'
}

fn main() {
	println(kind(Animal(Dog{'rex'})) == plain(Animal(Dog{'rex'})))
}
