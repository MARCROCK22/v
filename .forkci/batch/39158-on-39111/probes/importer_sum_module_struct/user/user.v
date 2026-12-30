module user

import mid { Box }

pub fn f() string {
	b := Box[int]('user')
	l := [Box[int]('list')]
	if l[0] is string {
		if b is string {
			return b + make()
		}
	}
	return 'none'
}

fn make() string {
	b := Box[int](mid.A[int]{
		x: 5
	})
	return match b {
		string { b }
		mid.A[int] { b.x.str() }
	}
}
