module kind

pub type Value = int | string

pub fn describe(v Value) string {
	return v.str()
}
