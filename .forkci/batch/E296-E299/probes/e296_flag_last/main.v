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

fn age(a Animal, skip bool) int {
	if a !is Cat || skip {
		return 0
	}
	return a.age
}

fn main() {
	println(age(Cat{'tom', 3}, false))
	println(age(Cat{'kit', 1}, false))
	println(age(Dog{'rex'}, false))
}
