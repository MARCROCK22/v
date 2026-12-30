module work

pub struct Job {
pub:
	n int
}

pub type Jobs = chan Job

pub fn new_jobs(size int) Jobs {
	return Jobs(chan Job{cap: size})
}
