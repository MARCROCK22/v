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

fn cat_age(c Cat) int {
	return c.age
}

fn age(a Animal, skip bool) int {
	if a !is Cat || skip {
		return 0
	}
	return cat_age(a)
}

fn main() {
	println(age(Cat{'tom', 3}, false))
	println(age(Dog{'rex'}, false))
}
