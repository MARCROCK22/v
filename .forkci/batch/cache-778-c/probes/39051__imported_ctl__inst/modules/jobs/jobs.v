module jobs

pub struct Item {
pub:
	name string
}

pub struct Job {
	t thread Item
}

fn item() Item {
	return Item{'x'}
}

pub fn start_item() thread Item {
	t := spawn item()
	return t
}

pub fn new_job() Job {
	return Job{
		t: start_item()
	}
}

pub fn (j Job) wait() string {
	return j.t.wait().name
}
