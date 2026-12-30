module geo

pub struct Job {
pub:
	id int
}

pub type Jobs = chan Job

pub struct Worker[T] {
pub:
	jobs  chan Job = chan Job{cap: 3}
	value T
}

pub fn capacity(ch chan Job) int {
	return ch.cap
}
