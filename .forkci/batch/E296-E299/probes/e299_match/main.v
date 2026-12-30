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

fn text(a Animal) string {
	return match a {
		Dog { a.str() }
		else { 'other' }
	}
}

fn main() {
	println(text(Dog{'rex'}).contains('rex'))
	println(text(Cat{'tom', 3}))
}
