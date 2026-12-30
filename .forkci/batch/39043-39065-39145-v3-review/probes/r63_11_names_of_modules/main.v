import config
import server.settings
import names { describe }

fn main() {
	$for param in settings.load.params {
		println(param.name)
	}
	$for param in describe.params {
		println(param.name)
	}
	$for field in settings.Limits.fields {
		println(field.name)
	}
	$for param in config.limits.params {
		println(param.name)
	}
	println(settings.load('a') + describe('b'))
	println(config.limits())
}
