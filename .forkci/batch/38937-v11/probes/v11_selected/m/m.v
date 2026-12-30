module m

import dep { Kind }

pub struct Box {
pub:
	v Kind = Kind.from_string('b') or { Kind.a }
	w Kind = Kind.from(5) or { Kind.a }
}
