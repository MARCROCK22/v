module other

pub type Id = int

pub fn (i Id) str() string {
	return 'other(${int(i)})'
}
