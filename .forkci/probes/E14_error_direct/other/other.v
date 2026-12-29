module other

pub type Error = int | string

pub fn describe(e Error) string {
	return e.str()
}
