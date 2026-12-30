module holders

import shapes { Shape }
import shapes as sh

pub struct Holder {
pub:
	n     int
	shape Shape = Shape{}
	item  sh.Item
}

pub struct Aliased {
pub:
	shape sh.Shape = sh.Shape{}
}
