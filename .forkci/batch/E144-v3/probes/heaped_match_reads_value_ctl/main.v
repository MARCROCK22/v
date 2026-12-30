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

struct PlainRef {
	p &Animal
}

fn kind(x Animal) (string, PlainRef) {
	a := x
	r := PlainRef{&a}
	match a {
		Dog { return 'dog ${a.n}', r }
		Cat { return 'cat ${a.age}', r }
		else { return 'other', r }
	}
}

fn main() {
	for x in [Animal(Dog{'rex'}), Animal(Cat{'tom', 3})] {
		text, _ := kind(x)
		println(text)
	}
}
