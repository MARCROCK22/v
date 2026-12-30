module bbb

pub type Unrelated = bool | string

pub fn name(r Unrelated) string {
	return match r {
		bool { 'bbool' }
		string { 'bstring' }
	}
}
