module tags

pub struct Named {
pub mut:
	n int = 4
}

pub struct Outer {
	Named
pub mut:
	m int = 5
}

pub fn outer(n int) Outer {
	return Outer{
		n: n
	}
}

pub fn count() int {
	return 7
}
