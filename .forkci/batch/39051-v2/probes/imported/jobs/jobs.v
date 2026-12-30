module jobs

pub struct Item {
pub:
	name string
}

pub struct Job {
	t thread []Item
}

pub fn items() []Item {
	return [Item{'x'}]
}

fn table() map[string]Item {
	return {
		'a': Item{'y'}
	}
}

pub fn start_items() thread []Item {
	t := spawn items()
	return t
}

pub fn start_table() thread map[string]Item {
	return spawn table()
}

pub fn new_job() Job {
	return Job{
		t: start_items()
	}
}

pub fn (j Job) wait() string {
	return j.t.wait()[0].name
}
