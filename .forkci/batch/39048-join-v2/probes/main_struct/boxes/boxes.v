module boxes

pub struct Local {
pub:
	size int
}

pub fn read[T](sizes Local) T {
	return if sizes.size > 0 { T{} } else { T{} }
}
