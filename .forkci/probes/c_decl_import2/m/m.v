module m

import a.lib

pub struct Z {
pub:
	n int = lib.size
	s string = lib.hello()
	k lib.Kind = lib.Kind.two
	q lib.Q = lib.Q{n: lib.size}
}
