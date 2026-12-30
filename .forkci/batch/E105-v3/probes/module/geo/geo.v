module geo

pub type Value = int | string

pub const value = Value('abc')

pub fn size() int {
	if value is string && value.len > 5 {
		return 0
	}
	return match value {
		int { value + 1 }
		string { value.len }
	}
}

pub fn show() {
	match value {
		int { println(value + 1) }
		string { println(value) }
	}
}
