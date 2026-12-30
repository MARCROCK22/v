module store

import settings

// read creates a Box in a file that imports a module with the name of a constant that another
// file of this module declares. The import counts for this file, not for the defaults.
pub fn read() string {
	b := Box{}
	return '${b.level} ${settings.level}'
}

// read_bounded creates a Bounded where a local variable has the name of the module that the
// defaults read.
pub fn read_bounded() string {
	limits := Conf{
		size: 90
	}
	b := Bounded{}
	return '${b.size} ${b.count} ${limits.size}'
}
