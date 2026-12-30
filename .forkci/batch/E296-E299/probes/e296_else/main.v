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
	return if a !is Cat || skip { 0 } else { a.age }
}

fn main() {
	println(age(Cat{'tom', 3}, false))
	println(age(Cat{'tom', 3}, true))
	println(age(Dog{'rex'}, false))
}
