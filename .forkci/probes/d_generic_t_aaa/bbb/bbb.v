module bbb

pub type Real = bool | string

pub fn name(r Real) string {
	return match r {
		bool { 'bbool' }
		string { 'bstring' }
	}
}
