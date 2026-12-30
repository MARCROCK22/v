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

fn dog_name(x ?Animal) (string, Ref) {
	a := x
	r := Ref{&a}
	if a != none {
		return (a as Dog).n, r
	}
	return 'none', r
}

fn main() {
	name, _ := dog_name(Animal(Dog{'rex'}))
	println(name)
}
