module boxes

import sizes

pub struct Box {
pub:
	n int = match sizes.kind {
		.one { 10 }
		.two { sizes.conf.size }
	}
}
