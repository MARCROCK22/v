module lib

pub fn time() string {
	return 'ab'#[..0] + '${@BUILD_TIMESTAMP}'
}
