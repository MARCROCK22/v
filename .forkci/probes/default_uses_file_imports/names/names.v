module names

struct Info {
	size int
}

const shape = Info{77}

pub struct Def {
pub:
	n int = shape.size
}

pub fn make() Def {
	return Def{}
}
