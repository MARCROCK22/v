module boxes

import glob

pub struct Box {
pub:
	s string = '${glob.level} ${glob.conf.size}'
}
