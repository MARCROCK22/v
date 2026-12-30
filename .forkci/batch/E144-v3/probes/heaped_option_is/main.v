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

struct Fish {
	n string
}

struct Ref {
	p &?Animal
}

fn kind(x ?Animal) (string, Ref) {
	a := x
	r := Ref{&a}
	if a != none {
		if a is Dog {
			return 'dog', r
		}
		if a is Cat {
			return 'cat', r
		}
		return 'other', r
	}
	return 'none', r
}

fn main() {
	for x in [Animal(Dog{'rex'}), Animal(Cat{'tom', 3}), Animal(Fish{'nemo'})] {
		text, _ := kind(x)
		println(text)
	}
}
