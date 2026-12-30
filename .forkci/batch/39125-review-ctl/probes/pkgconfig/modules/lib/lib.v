module lib

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub fn has() string {
	$if $pkgconfig('rvpkg') {
		return 'yes'
	} $else {
		return 'no'
	}
}
