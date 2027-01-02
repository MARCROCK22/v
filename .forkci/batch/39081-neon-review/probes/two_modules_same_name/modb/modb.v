module modb

pub type Id = int

pub fn (i Id) str() string {
	return 'b(${int(i)})'
}
