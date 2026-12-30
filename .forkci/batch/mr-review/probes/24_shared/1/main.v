module main

import lib

@[export: 'first']
pub fn first() int {
	return lib.used()
}
