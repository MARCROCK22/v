module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub interface Shower {
	str() string
}

fn wrap[T](v T) Shower {
	return v
}

pub fn show[T](v T) string {
	return wrap(v).str()
}
