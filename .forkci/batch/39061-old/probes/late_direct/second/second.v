module second

import third

pub fn report() string {
	return third.report()
}
