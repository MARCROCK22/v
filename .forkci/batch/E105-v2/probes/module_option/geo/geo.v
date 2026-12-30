module geo

pub const maybe = get(5)

fn get(n int) ?int {
	return n
}

pub fn inside() bool {
	return maybe != none && maybe > 3
}
