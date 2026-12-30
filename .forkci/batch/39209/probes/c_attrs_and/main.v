struct App {}

@['GET /users'; inline]
fn (a App) get_user(id int, name string) {}

@['POST /users']
fn (a App) post_user(id int) {}

fn (a App) other() {}

fn main() {
	$for method in App.methods {
		$if method.attrs[0] != '' && method.attrs[1] == '' {
			println('${method.name} then')
		} $else {
			println('${method.name} else')
		}
	}
}
