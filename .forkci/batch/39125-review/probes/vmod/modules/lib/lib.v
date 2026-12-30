module lib

import os

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub fn about() string {
	return @VMOD_FILE.find_between("version: '", "'") + ' ' + os.file_name(@VMODROOT)
}
