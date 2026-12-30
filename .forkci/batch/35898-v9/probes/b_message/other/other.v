module other

pub type Error = string | int

pub fn touch() string {
	return '${Error(1)} ${Error{}}'
}

pub type MessageError = string | int
