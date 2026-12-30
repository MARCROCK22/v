module main

import answers
import lib

@[export: 'first']
pub fn first() int {
	return lib.used() + answers.answer()
}
