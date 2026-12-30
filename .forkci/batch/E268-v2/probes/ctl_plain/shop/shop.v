module shop

pub struct Job {
pub:
	id int
}

pub struct Desk {
pub:
	jobs chan Job = chan Job{cap: 9}
}

pub fn capacity(ch chan Job) int {
	return ch.cap
}
