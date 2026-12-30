module geo

pub struct Job {
pub:
	id int
}

pub struct Worker {
pub:
	jobs chan Job = chan Job{cap: 3}
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

pub fn capacity(ch chan Job) int {
	return ch.cap
}

pub fn new_worker() Worker {
	return Worker{}
}
