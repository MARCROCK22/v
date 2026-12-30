module other

pub fn used() int {
	a, b := both()
	return a + int(b)
}

fn both() (int, i64) {
	return 4, 6
}
