module aaa

pub type Real = int | string

pub fn name(r Real) string {
	return match r {
		int { 'aint' }
		string { 'astring' }
	}
}
