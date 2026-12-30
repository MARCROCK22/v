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

fn name(a Animal) string {
	return a.n
}

fn both(a Animal, skip bool) string {
	if a !is Cat || skip {
		return name(a)
	}
	b := Animal(a)
	return '${name(a)} ${name(b)} ${a is Cat}'
}

fn main() {
	println(both(Cat{'tom', 3}, false))
	println(both(Dog{'rex'}, false))
}
