module mid

import lib

pub enum Mode {
	on
	z
}

pub struct W {
pub:
	b lib.Box
	k int = int(Mode.z)
}

pub fn f() string {
	a := []lib.Box{len: 1}
	b := [1]lib.Box{}
	c := map[string]lib.Box{}
	d := lib.Box{}
	return '${a[0].n} ${a[0].m} ${b[0].n} ${b[0].m} ${c['x'].n} ${c['x'].m} ${d.n} ${d.m} ${int(Mode.z)}'
}
