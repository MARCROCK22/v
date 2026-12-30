@[has_globals]
module config

pub struct Part {
pub:
	depth int
}

pub struct Common {
pub:
	part Part
}

__global app_common = Common{}
