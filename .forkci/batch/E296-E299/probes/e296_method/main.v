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

fn (c Cat) years() string {
	return '${c.age} years'
}

fn years(a Animal, skip bool) string {
	if (a !is Cat) || skip {
		return 'no'
	}
	return a.years()
}

fn main() {
	println(years(Cat{'tom', 3}, false))
	println(years(Dog{'rex'}, false))
}
