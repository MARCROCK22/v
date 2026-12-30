module user

import value { Box }

struct Keep {
	b Box[int]
}

pub fn f() string {
	n := Box[int]{
		v: 4
	}
	m := Box[int]{}.z
	l := []Box[int]{len: 1}
	return '${n.v} ${m} ${l[0].z} ${Keep{}.b.z}'
}
