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

fn name(a ?Animal) string {
	if a == none || a !is Cat || a.age < 2 {
		return 'no'
	}
	return '${a.n} ${a.age}'
}

fn main() {
	println(name(Animal(Cat{'tom', 3})))
	println(name(Animal(Cat{'kit', 1})))
	println(name(Animal(Dog{'rex'})))
}
