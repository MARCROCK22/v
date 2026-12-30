module near

import tools as stdatomic

pub fn count() int {
	return stdatomic.count()
}
