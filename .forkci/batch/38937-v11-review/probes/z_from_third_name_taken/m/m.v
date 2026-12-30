module m

import dep

pub struct Box {
pub:
	k int
	v dep.Kind = dep.Kind.from_string('b') or { dep.Kind.a }
	w dep.Kind = dep.Kind.from(5) or { dep.Kind.a }
}
