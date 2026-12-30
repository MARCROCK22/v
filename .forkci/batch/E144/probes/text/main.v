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

struct Bird {
	n string
}

fn (b Bird) str() string {
	return 'bird ${b.n}'
}

fn plain(a Animal) []string {
	if a is Dog {
		return ['${a}', a.str(), '${a:s}']
	}
	if a is Bird {
		return ['${a}', a.str(), '${a:s}']
	}
	return ['${a}']
}

fn option(a ?Animal) []string {
	if a != none {
		if a is Dog {
			return ['${a}', a.str(), '${a:s}']
		}
		if a is Bird {
			return ['${a}', a.str(), '${a:s}']
		}
		return ['${a}']
	}
	return []
}

fn main() {
	for a in [Animal(Dog{'rex'}), Animal(&Dog{'max'}), Animal(Bird{'tweety'}), Animal(&Bird{'woody'}),
		Animal(Cat{'tom', 3})] {
		p := plain(a)
		o := option(a)
		println('${p == o} ${o.len} ${o[0].contains(a.n)}')
		if p != o {
			println(p)
			println(o)
		}
	}
}
