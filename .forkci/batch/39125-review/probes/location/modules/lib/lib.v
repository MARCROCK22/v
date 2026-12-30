module lib

import os

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub fn place() string {
	return @LOCATION.all_after_last('/') + ' ' + @LINE + ' ' + @FN + ' ' + os.file_name(@FILE)
}

pub fn place_of[T](x T) string {
	return @LOCATION.all_after_last('/') + ' ${x}'
}
