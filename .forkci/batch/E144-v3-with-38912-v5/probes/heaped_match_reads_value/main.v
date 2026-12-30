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
	if a != none {
		match a {
			Dog { return 'dog ${a.n}', r }
			Cat { return 'cat ${a.age}', r }
			else { return 'other', r }
		}
	}
	return 'none', r
}

fn main() {
	for x in [?Animal(Dog{'rex'}), ?Animal(Cat{'tom', 3}), ?Animal(none)] {
		text, _ := kind(x)
		println(text)
	}
}
