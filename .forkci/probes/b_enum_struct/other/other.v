module other

pub type Error = string | int

pub fn touch() string {
	return '${Error(1)} ${Error{}}'
}

pub type Thing = string | int

pub type Kind = string | int
