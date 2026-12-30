module calc

pub struct Counter {
pub mut:
	n int
}

pub fn Counter.step(mut c Counter) {
	c.n++
}

pub const act = Counter.step
