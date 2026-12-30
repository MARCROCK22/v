module zone

pub const names = ["x", "y"]

fn init() {
	println("init zone")
}

fn cleanup() {
	println("cleanup zone")
}

pub fn where() string {
	return names.join("+")
}
