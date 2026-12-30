module geo

pub struct Job {
pub:
	id int
}

pub struct Worker {
pub:
	maps chan map[string]Job = chan map[string]Job{cap: 2}
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

pub fn capacity(ch chan Job) int {
	return ch.cap
}
