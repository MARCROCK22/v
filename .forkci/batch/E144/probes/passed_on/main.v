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

fn plain(a Animal) string {
	return 'animal ${a.n}'
}

fn dog(d Dog) string {
	return 'dog ${d.n}'
}

fn dog_ref(d &Dog) string {
	return 'ref ${d.n}'
}

fn as_dog(a ?Animal) ?Dog {
	if a != none && a is Dog {
		return a
	}
	return none
}

fn all(a ?Animal) string {
	if a != none {
		if a is Dog {
			d := a
			list := [a.n, d.n]
			return '${plain(a)}, ${dog(a)}, ${dog_ref(a)}, ${list}'
		}
		return plain(a)
	}
	return 'none'
}

fn main() {
	println(all(Animal(Dog{'rex'})))
	println(all(Animal(Cat{'tom', 3})))
	d := as_dog(Animal(Dog{'max'})) or { Dog{'?'} }
	println(d.n)
	e := as_dog(Animal(Cat{'tom', 3})) or { Dog{'?'} }
	println(e.n)
}
