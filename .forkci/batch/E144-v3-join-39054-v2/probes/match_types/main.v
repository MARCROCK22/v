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
		match a {
			Dog { return 'dog ${a.n}' }
			Cat { return 'cat ${a.n} ${a.age}' }
			else { return 'other ${a.n}' }
		}
	}
	return 'none'
}

fn value(a ?Animal) string {
	if a != none {
		x := match a {
			Cat { a.age }
			Dog { a.n.len }
			else { -1 }
		}
		return 'value ${x}'
	}
	return 'none'
}

fn several(a ?Animal) string {
	if a == none {
		return 'none'
	}
	return match a {
		Dog, Cat { 'pet ${a.n}' }
		else { 'other ${a.n}' }
	}
}

fn main() {
	for a in [Animal(Dog{'rex'}), Animal(Cat{'tom', 3}), Animal(Fish{'nemo'})] {
		println(kind(a))
		println(value(a))
		println(several(a))
	}
	println(kind(none))
	println(value(none))
	println(several(none))
}
