module geo

pub struct Job {
pub:
	id int
}

const limit = 3

pub struct Worker {
pub:
	jobs chan Job = chan Job{cap: 3}
	size int = match limit {
		3 { 1 }
		else { 2 }
	}
}

pub fn capacity(ch chan Job) int {
	return ch.cap
}
