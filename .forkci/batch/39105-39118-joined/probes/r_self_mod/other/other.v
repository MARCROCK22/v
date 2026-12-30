module other

pub fn first() int {
	return 1
}

pub fn clone() int {
	return 2
}

// a file of the module names its own module
pub fn run() string {
	return '${other.first()} ${other.clone()}'
}
