module calc

pub __global act = swap

pub struct Counter {
pub mut:
	n int
	items []int
}

fn swap(mut c &Counter) {
	c = &Counter{
		n: 5
	}
}
