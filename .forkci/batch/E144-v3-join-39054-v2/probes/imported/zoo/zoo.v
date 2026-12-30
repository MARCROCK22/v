module zoo

pub interface Animal {
	n string
}

pub struct Dog {
pub:
	n string
}

pub struct Cat {
pub:
	n   string
	age int
}

pub struct Fish {
pub:
	n string
}

pub fn make(kind string) Animal {
	return match kind {
		'dog' { Animal(Dog{'rex'}) }
		'cat' { Animal(Cat{'tom', 3}) }
		else { Animal(Fish{'nemo'}) }
	}
}

pub fn kind(a ?Animal) string {
	if a != none {
		if a is Dog {
			return 'zoo dog ${a.n}'
		}
	}
	return 'zoo other'
}
