module holder

import maps.zone

type Cell = [zone.limit]zone.Row | string

fn kind(value Cell) string {
	return match value {
		[zone.limit]zone.Row { 'row' }
		string { 'text' }
	}
}

pub fn show() string {
	return kind(Cell([zone.limit]zone.Row{})) + kind(Cell('a'))
}
