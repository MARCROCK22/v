module value

pub type Value = int | string

pub fn name(r Value) string {
	return match r {
		int { 'vint' }
		string { 'vstring' }
	}
}
