module boxes

import sizes

pub struct Box {
pub:
	s string = if sizes.size == 1 { sizes.name } else { 'no' }
}
