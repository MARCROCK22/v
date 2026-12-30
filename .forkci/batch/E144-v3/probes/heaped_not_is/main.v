interface Animal {
	n string
}

struct Dog {
	n string
}

struct Cat {
	n   string
	age int
}

struct Ref {
	p &?Animal
}

fn kind(x ?Animal) (string, Ref) {
	a := x
	r := Ref{&a}
	if a == none {
		return 'none', r
	}
	if a !is Dog {
		return 'no dog', r
	}
	return 'dog', r
}

fn main() {
	for x in [?Animal(Cat{'tom', 3}), ?Animal(Dog{'rex'}), ?Animal(none)] {
		text, _ := kind(x)
		println(text)
	}
}
