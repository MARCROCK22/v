struct App {}

fn (a App) get_a() int {
	return 1
}

fn (a App) list() string {
	return 'two'
}

fn main() {
	app := App{}
	$for method in App.methods {
		$if method.name == 'get_a' {
			n := app.$method()
			println('get ${n}')
		} $else {
			s := app.$method()
			println('other ${s}')
		}
	}
}
