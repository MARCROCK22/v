module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'id${int(i)}'
}

pub struct Pair {
pub:
	n int
}

pub type Vec = Pair

pub fn (a Vec) + (b Vec) Vec {
	return Vec(Pair{
		n: a.n * 100 + b.n
	})
}
