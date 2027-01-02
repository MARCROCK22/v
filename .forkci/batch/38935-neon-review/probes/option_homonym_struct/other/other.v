module other

pub struct Plain {
pub:
	n int
}

pub fn maybe_plain(ok bool) ?Plain {
	if !ok {
		return none
	}
	return Plain{6}
}
