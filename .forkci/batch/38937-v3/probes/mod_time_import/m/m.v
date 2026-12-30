module m

import time

pub struct Box {
pub:
	v time.Duration = 30 * time.second
	w i64 = i64(time.minute) / 2
	x []i64 = [i64(time.second)].map(it / 1000)
	y time.Time = time.unix(0)
	z string = time.unix(0).format()
}
