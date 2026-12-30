module user

import tags { Named }

pub const first = Named{
	n: 11
}

pub struct Holder {
pub:
	tag  Named = Named{
		n: 12
	}
	list []Named = [Named{}]
}

pub fn make[T](x T) string {
	s := Named{
		n: 13
	}
	return '${x} ${s.n} ${Named{}.n}'
}

pub fn read(s &Named) int {
	return s.n
}
