module generics

pub struct Item {
pub mut:
	n int
}

pub interface Counter {
	count() int
}

pub interface Named {
	name() string
}
