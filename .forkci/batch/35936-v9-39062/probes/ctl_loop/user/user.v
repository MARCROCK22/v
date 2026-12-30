module user

import draw.room


pub fn text() string {
	row := [room.limit]int{init: index}
	mut sum := 0
	for i in 0 .. room.limit {
		sum += row[i]
	}
	for item in row {
		sum += item
	}
	s := sum.str()
	return s
}
