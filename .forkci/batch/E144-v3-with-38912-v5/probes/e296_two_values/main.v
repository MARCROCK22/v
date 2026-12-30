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

fn ages(a Animal, b Animal) int {
	if a !is Cat || b !is Cat {
		return 0
	}
	return a.age + b.age
}

fn main() {
	println(ages(Cat{'tom', 3}, Cat{'kit', 1}))
	println(ages(Cat{'tom', 3}, Dog{'rex'}))
}
