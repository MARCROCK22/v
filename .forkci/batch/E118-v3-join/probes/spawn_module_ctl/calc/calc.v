module calc

pub struct Counter {
pub mut:
	n int
	items []int
}

pub fn count(mut c Counter) {
	c.n++
	c.items << c.n
}
