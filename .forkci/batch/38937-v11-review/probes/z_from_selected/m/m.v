module m

import dep { Kind }

pub struct Box {
pub:
	k int
	v Kind = Kind.from_string('b') or { Kind.a }
	w Kind = Kind.from(5) or { Kind.a }
}
