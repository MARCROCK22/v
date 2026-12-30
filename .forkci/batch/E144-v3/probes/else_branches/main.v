interface Animal {
	n string
}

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

fn negated(a ?Animal) string {
	if a != none {
		if a !is Dog {
			return 'no dog ${a.n}'
		} else {
			return 'dog ${a.n}'
		}
	}
	return 'none'
}

fn inside_else(a ?Animal) string {
	if a != none {
		match a {
			Dog {
				return 'dog ${a.n}'
			}
			else {
				if a is Cat {
					return 'cat ${a.age} ${a.n}'
				}
				return 'other ${a.n}'
			}
		}
	}
	return 'none'
}

fn else_if(a ?Animal) string {
	if a != none {
		return if a is Dog {
			'dog ' + a.n
		} else if a is Cat {
			'cat ${a.age}'
		} else {
			'other ' + a.n
		}
	}
	return 'none'
}

fn main() {
	for x in [Animal(Dog{'rex'}), Animal(Cat{'tom', 3}), Animal(Fish{'nemo'})] {
		println('${negated(x)}, ${inside_else(x)}, ${else_if(x)}')
	}
}
