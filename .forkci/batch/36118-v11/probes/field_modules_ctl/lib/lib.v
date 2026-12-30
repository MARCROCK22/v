module lib

pub interface Named {
mut:
	name string
}

pub struct Ban {
pub mut:
	name string
}

pub fn get(n Named) string {
	return n.name
}

pub fn set(mut n Named, name string) {
	n.name = name
}
