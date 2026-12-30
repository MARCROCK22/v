module lib

pub fn hash() string {
	return 'ab'#[..0] + '${@VMODHASH}'
}
