module holder

import maps.zone

fn kind[T](value T) string {
	$if T is [zone.limit]int {
		return 'row'
	} $else {
		return 'other'
	}
}

pub fn show() string {
	return kind([zone.limit]int{})
}
