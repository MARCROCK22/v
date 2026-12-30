module shapes

import mid

pub type Thing = mid.Item | int

pub fn show(thing Thing) string {
	if thing is mid.Item {
		return thing.text
	}
	return 'int'
}
