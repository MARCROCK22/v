module calc

import base

pub const act = swap

fn swap(mut c &base.Counter) {
	c = &base.Counter{
		n: 5
	}
}
