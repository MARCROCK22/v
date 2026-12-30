module m

import dep as d

pub struct Box {
pub:
	k int

}

pub fn f() bool {
	p := d.Perm.zero()
	return p.is_empty()
}
