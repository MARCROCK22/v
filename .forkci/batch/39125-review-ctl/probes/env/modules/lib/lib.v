module lib

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub const at_start = $env('RV_B')

pub fn value() string {
	return $env('RV_A')
}
