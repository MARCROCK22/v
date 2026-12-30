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

pub struct Holder {
pub:
	s Shower
}

pub fn show[T](v T) string {
	h := Holder{
		s: v
	}
	return h.s.str()
}
