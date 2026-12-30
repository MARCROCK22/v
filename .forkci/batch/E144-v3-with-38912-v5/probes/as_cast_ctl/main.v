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

fn name(a Animal) string {
	return (a as Dog).n + ' ' + a.n
}

fn copied(a Animal) string {
	d := a as Dog
	return d.n
}

fn age(a Animal) int {
	return if true { (a as Cat).age } else { -1 }
}

fn reference(a &Animal) string {
	return (a as Dog).n
}

struct Holder {
	pet Animal
}

fn held(h Holder) string {
	return (h.pet as Dog).n
}

fn main() {
	println(name(Animal(Dog{'rex'})))
	println(copied(Animal(Dog{'max'})))
	println(age(Animal(Cat{'tom', 3})))
	a := Animal(Dog{'bo'})
	println(reference(&a))
	println(held(Holder{Animal(Dog{'bello'})}))
}
