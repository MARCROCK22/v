struct Dog {
	n string
}

struct Cat {
	n   string
	age int
}

type Animal = Cat | Dog

fn cat_age(c Cat) int {
	return c.age
}

fn age(a Animal) int {
	if a !is Cat || a.age < 2 {
		return 0
	}
	return a.age + cat_age(a)
}

fn main() {
	println(age(Cat{'tom', 3}))
	println(age(Cat{'kit', 1}))
	println(age(Dog{'rex'}))
}
