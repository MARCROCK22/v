module user

import tags { Label }

pub const first = Label{
	n: 11
}

pub struct Holder {
pub:
	tag  Label = Label{
		n: 12
	}
	list []Label = [Label{}]
}

pub fn make[T](x T) string {
	s := Label{
		n: 13
	}
	return '${x} ${s.n} ${Label{}.n}'
}

pub fn read(s &Label) int {
	return s.n
}
