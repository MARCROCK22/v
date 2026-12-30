module geo

pub struct Job {
pub:
	id int
}

pub type Jobs = chan Job

pub struct Worker {
pub:
	jobs  chan Job = chan Job{cap: 3}
	name string
}

pub fn capacity(ch chan Job) int {
	return ch.cap
}
