module holders

import a.shapes as sa
import b.shapes as sb

pub struct Holder {
pub:
	a sa.Shape = sa.Shape{}
	b sb.Shape = sb.Shape{}
}
