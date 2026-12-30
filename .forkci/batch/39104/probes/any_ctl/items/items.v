module items

pub fn size() int {
	return 200
}

pub fn first() string {
	return 'module first'
}

pub fn last() string {
	return 'module last'
}

pub fn clone() []string {
	return ['module', 'clone', 'x']
}

pub fn reverse() []string {
	return ['module reverse']
}

pub fn sorted() []string {
	return ['module sorted']
}

pub fn join(s string) string {
	return 'module join'
}

pub fn contains(s string) bool {
	return false
}

pub fn index(s string) int {
	return 77
}

pub fn map(n int) []int {
	return [77]
}

pub fn filter(b bool) []string {
	return ['module filter']
}

pub fn any(b bool) bool {
	return false
}

pub fn keys() []string {
	return ['module keys']
}

pub fn to_upper() string {
	return 'module upper'
}

pub fn double() int {
	return 77
}
