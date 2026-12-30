@[has_globals]
module config

pub struct Settings {
pub:
	width int
	inner Part
}

pub struct Part {
pub:
	depth int
}

pub struct Common {
pub:
	part Part
}

__global app_settings = Settings{}

pub fn show_own() {
	$for field in app_settings.fields {
		println(field.name)
	}
}
