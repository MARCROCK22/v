module main

import zoo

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

fn own(a ?Animal) string {
	if a != none {
		return match a {
			Dog { 'dog ${a.n}' }
			Cat { 'cat ${a.age}' }
			else { 'other' }
		}
	}
	return 'none'
}

fn of_zoo(a ?zoo.Animal) string {
	if a != none {
		if a is zoo.Wolf {
			return 'wolf ${a.teeth}'
		}
		return 'bear ${(a as zoo.Bear).weight}'
	}
	return 'none'
}

fn main() {
	println(own(Animal(Dog{'rex'})))
	println(own(Animal(Cat{'tom', 3})))
	println(of_zoo(zoo.Animal(zoo.Wolf{42})))
	println(of_zoo(zoo.Animal(zoo.Bear{300})))
	println(zoo.kind(zoo.Animal(zoo.Wolf{40})))
	println(zoo.kind(zoo.Animal(zoo.Bear{310})))
}
