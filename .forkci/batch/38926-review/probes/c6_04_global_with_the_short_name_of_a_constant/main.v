import config
import app.config as app_config

fn main() {
	$for f in config.limits.fields {
		println(f.name)
	}
	println(app_config.limits.size + config.limits.size)
}
