module boxes

struct Conf {
	size int
}

const sizes = Conf{
	size: 700
}

pub fn read_constant() int {
	return sizes.size
}
