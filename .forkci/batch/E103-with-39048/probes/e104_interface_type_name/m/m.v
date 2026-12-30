module m

pub interface Animal {
	name string
}

pub struct Dog {
pub:
	name string
}

pub struct Box {
pub:
	name string = Animal(Dog{}).type_name()
}

pub fn name() string {
	return Animal(Dog{}).type_name()
}
