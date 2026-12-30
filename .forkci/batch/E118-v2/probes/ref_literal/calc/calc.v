module calc

import base

pub const act = fn (mut c &base.Counter) {
	c = &base.Counter{
		n: 5
	}
}
