module other

pub type Id = int

pub fn (i Id) str() string {
	return 'other(${int(i)})'
}

pub fn maybe_id(ok bool) ?Id {
	if !ok {
		return none
	}
	return Id(2)
}
