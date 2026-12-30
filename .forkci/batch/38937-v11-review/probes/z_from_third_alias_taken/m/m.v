module m

import dep as d

pub struct Box {
pub:
	k int
	v d.Kind = d.Kind.from_string('b') or { d.Kind.a }
	w d.Kind = d.Kind.from(5) or { d.Kind.a }
}
