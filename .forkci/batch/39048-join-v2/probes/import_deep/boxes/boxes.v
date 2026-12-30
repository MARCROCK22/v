module boxes

import deep.inner

pub struct Box {
pub:
	n int = inner.size
	k inner.Kind = inner.Kind.two
}
