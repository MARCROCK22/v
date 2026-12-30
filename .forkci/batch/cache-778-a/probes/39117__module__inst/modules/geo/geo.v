module geo

pub struct Job {
pub:
	id   int
	name string
}

pub type Jobs = chan Job
pub type Ids = chan int

pub fn make(n int) Jobs {
	return Jobs{
		cap: n
	}
}

pub fn capacity(q chan Job) int {
	return q.cap
}
