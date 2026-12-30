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

interface Swimmer {
	swim() string
}

fn (f Fish) swim() string {
	return '${f.n} swims'
}

fn by_is(a ?Animal) string {
	if a != none {
		if a is Swimmer {
			return 'swims'
		}
		return 'drowns'
	}
	return 'none'
}

fn by_match(a ?Animal) string {
	if a != none {
		return match a {
			Dog { 'dog' }
			Swimmer { 'swims' }
			else { 'drowns' }
		}
	}
	return 'none'
}

fn main() {
	for x in [Animal(Dog{'rex'}), Animal(Cat{'tom', 3}), Animal(Fish{'nemo'})] {
		println('${by_is(x)} ${by_match(x)}')
	}
}
