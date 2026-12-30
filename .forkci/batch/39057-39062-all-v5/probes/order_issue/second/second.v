module second

import third

pub fn f() int {
	return third.f()
}
