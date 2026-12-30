module sites

import shape

$if shape.size == 5 {
	pub const top = 'five'
} $else {
	pub const top = 'other'
}

pub fn run() string {
	$if shape.size == 5 {
		return 'five ' + top
	} $else {
		return 'other ' + top
	}
}
