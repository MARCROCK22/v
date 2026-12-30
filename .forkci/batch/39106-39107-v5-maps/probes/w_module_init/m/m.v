module m

pub struct Version {
pub:
	number int
	build  int
}

pub fn (a Version) == (b Version) bool {
	return a.number == b.number
}

const known = [Version{1, 5}]

pub const found = Version{1, 0} in known
pub const text = if found { 'found' } else { 'missing' }

fn init() {
	println('init ${text}')
}
