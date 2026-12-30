module items

import shapes { Shape }

pub struct Item {
pub mut:
	n int
	shape Shape = Shape{}
}

pub struct Other {
pub:
	shape &Shape = &Shape{}
}
