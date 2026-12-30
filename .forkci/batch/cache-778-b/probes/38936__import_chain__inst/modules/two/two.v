module two

import shape

pub const size = 2

pub fn run() string {
	$if shape.name == 'x' && shape.size == 5 {
		return 'two x'
	} $else {
		return 'wrong'
	}
}
