module m

import other as lib

pub fn make() Box {
	return Box{}
}

pub fn n() int {
	return lib.size
}
