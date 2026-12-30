module shapes

pub struct Box {
pub:
	value int
}

pub fn (b Box) owner[U](_ U) string {
	return 'shapes plain ${U.name}'
}

pub fn value_of[X](x X) string {
	f := x.owner[string]
	return f('a')
}
