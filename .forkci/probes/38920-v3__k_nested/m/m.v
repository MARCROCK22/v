module m

import a.lib

pub struct Box {
pub:
	f Inner = Inner{k: lib.Kind.two}
}

pub struct Inner {
pub:
	k lib.Kind
}
