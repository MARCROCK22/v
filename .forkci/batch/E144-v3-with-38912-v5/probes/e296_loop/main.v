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

fn main() {
	mut sum := 0
	for a in [Animal(Cat{'tom', 3}), Animal(Dog{'rex'}), Animal(Cat{'kit', 1})] {
		if a !is Cat || a.age < 2 {
			continue
		}
		sum += a.age
	}
	println(sum)
}
