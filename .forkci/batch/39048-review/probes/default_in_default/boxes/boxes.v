module boxes

import crates
import sizes

pub struct Box {
pub:
	i crates.Inner
	j crates.Inner = crates.Inner{
		n: sizes.conf.size
	}
	k []crates.Inner = [crates.Inner{}]
}
