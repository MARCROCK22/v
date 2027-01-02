module sub

pub type Id = int

pub fn (i Id) str() string {
	return 'sub(${int(i)})'
}
