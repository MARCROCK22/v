module holder

import shapes as zone

fn kind[T](value T) string {
	$if T is [zone.limit]u8 {
		return 'bytes'
	} $else $if T in [[int(zone.Size.big)]u16, string] {
		return 'words'
	} $else {
		return 'other'
	}
}

pub fn show() string {
	return '${kind([zone.limit]u8{})} ${kind([zone.limit]u16{})} ${kind([zone.limit]int{})}'
}
