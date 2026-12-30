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

fn name(a ?Animal) string {
	if a != none {
		return (a as Dog).n + ' ' + a.n
	}
	return 'none'
}

fn copied(a ?Animal) string {
	if a == none {
		return 'none'
	}
	d := a as Dog
	return d.n
}

fn age(a ?Animal) int {
	return if a != none { (a as Cat).age } else { -1 }
}

fn reference(a ?&Animal) string {
	if a != none {
		return (a as Dog).n
	}
	return 'none'
}

struct Holder {
	pet ?Animal
}

fn held(h Holder) string {
	if h.pet != none {
		return (h.pet as Dog).n
	}
	return 'none'
}

fn main() {
	println(name(Animal(Dog{'rex'})))
	println(name(none))
	println(copied(Animal(Dog{'max'})))
	println(age(Animal(Cat{'tom', 3})))
	println(age(none))
	a := Animal(Dog{'bo'})
	println(reference(&a))
	println(held(Holder{Animal(Dog{'bello'})}))
	println(held(Holder{}))
}
