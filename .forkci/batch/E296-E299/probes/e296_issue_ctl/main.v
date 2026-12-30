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

fn age(a Animal) int {
	if a !is Cat {
		return 0
	}
	if a.age < 2 {
		return 0
	}
	return a.age
}

fn main() {
	println(age(Cat{'tom', 3}))
	println(age(Cat{'kit', 1}))
	println(age(Dog{'rex'}))
}
