module cache

pub const limit = 9

pub struct Conf {
pub:
	name string = 'conf'
}

pub const conf = Conf{}

pub fn clear(name string) int {
	return name.len
}
