module shop

pub struct Job {
pub:
	id int
}

pub type Jobs = chan Job

pub fn new_jobs() Jobs {
	return Jobs(chan Job{cap: 9})
}

pub fn capacity(ch chan Job) int {
	return ch.cap
}
