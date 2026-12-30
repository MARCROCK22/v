module base

pub struct Counter {
pub mut:
	n int
}

pub fn add_mut(mut n []int) {
	n << 1000
}

pub fn step(mut c Counter) {
	c.n++
}

pub fn swap(mut c &Counter) {
	c = &Counter{
		n: 5
	}
}
