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

fn name(a Animal, skip bool) string {
	if a !is Cat || skip {
		return 'no'
	}
	return a.n
}

fn main() {
	println(name(Cat{'tom', 3}, false))
	println(name(Cat{'tom', 3}, true))
	println(name(Dog{'rex'}, false))
}
