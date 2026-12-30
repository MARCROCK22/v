module holder

import shapes as zone

type Cell = [zone.limit]u8 | [zone.limit]zone.Row | string

fn kind(cell Cell) string {
	return match cell {
		[zone.limit]u8 { 'bytes' }
		[zone.limit]zone.Row { 'rows' }
		string { 'text' }
	}
}

pub fn show() string {
	return '${kind(Cell([zone.limit]u8{}))} ${kind(Cell([zone.limit]zone.Row{}))}'
}
