module other

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'other check'
}
