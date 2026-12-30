interface Animal {
	name string
}

struct Dog {
	name string
}

struct Cat {
	name string
	age  int
}

fn plain(a Animal) string {
	if a is Dog {
		return 'dog ${a}'
	}
	if a is Cat {
		return 'cat ${a}'
	}
	return 'other'
}

fn option(a ?Animal) string {
	if a != none {
		if a is Dog {
			return 'dog ${a}'
		}
		if a is Cat {
			return 'cat ${a}'
		}
	}
	return 'none'
}

fn main() {
	println(option(Animal(Dog{'rex'})) == plain(Dog{'rex'}))
	println(option(Animal(Cat{'tom', 3})) == plain(Cat{'tom', 3}))
	println(option(none))
}
