module boxes

import sizes

pub struct Box {
pub:
	c sizes.Conf = sizes.Conf{ ...sizes.conf, size: 8 }
}
