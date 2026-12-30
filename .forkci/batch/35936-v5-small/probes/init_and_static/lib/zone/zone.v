module zone

__global order = ''

pub const seed = 5

fn init() {
	order += 'low '
}

pub fn note(s string) {
	order += s
}

pub fn text() string {
	return order
}
