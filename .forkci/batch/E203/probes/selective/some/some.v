module some

import other { Box, TwinBox }

pub fn show_box() string {
	b := Box[int]{3}
	return '${b} ' + b.str()
}

pub fn show_twin_box() string {
	b := TwinBox[int]{3}
	return '${b} ' + b.str()
}
