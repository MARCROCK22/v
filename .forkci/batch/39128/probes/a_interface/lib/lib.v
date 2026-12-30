module lib

pub interface Animal {
	name string
}

pub fn Animal.count() int {
	return 4
}

pub fn f() int {
	return Animal.count()
}
