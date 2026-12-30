module lib

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub fn kind() string {
	$if extra ? {
		return 'extra'
	} $else {
		return 'plain'
	}
}

pub fn num() int {
	return $d('num', 5)
}
