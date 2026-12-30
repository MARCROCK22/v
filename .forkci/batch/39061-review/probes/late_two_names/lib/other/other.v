module other

pub struct Thing {
pub:
	n int = 6
}

pub fn (t Thing) text() string {
	return 'thing ${t.n}'
}
