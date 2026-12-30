module calc

pub struct Counter {
pub mut:
	n int
	items []int
}

pub const inc = count

fn count(mut c Counter) {
	c.n++
	c.items << c.n
}
