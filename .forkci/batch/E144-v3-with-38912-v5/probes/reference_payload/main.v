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

fn kind(a ?&Animal) string {
	if a != none {
		if a is Dog {
			return 'dog ${a.n}'
		}
		return match a {
			Cat { 'cat ${a.n} ${a.age}' }
			else { 'other' }
		}
	}
	return 'none'
}

fn main() {
	dog := Animal(Dog{'rex'})
	cat := Animal(Cat{'tom', 3})
	println(kind(&dog))
	println(kind(&cat))
	println(kind(none))
}
