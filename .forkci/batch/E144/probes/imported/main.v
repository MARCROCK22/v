module main

import zoo { Cat }

fn kind(a ?zoo.Animal) string {
	if a != none {
		if a is zoo.Dog {
			return 'dog ${a.n}'
		}
		return match a {
			Cat { 'cat ${a.age}' }
			else { 'other' }
		}
	}
	return 'none'
}

fn main() {
	println(kind(zoo.make('dog')))
	println(kind(zoo.make('cat')))
	println(kind(zoo.make('fish')))
	println(zoo.kind(zoo.make('dog')))
	println(zoo.kind(zoo.make('cat')))
	println(kind(none))
}
