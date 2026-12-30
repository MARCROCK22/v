struct App {}

@['GET /users'; inline]
fn (a App) get_user(id int, name string) {}

@['POST /users']
fn (a App) post_user(id int) {}

fn (a App) other() {}

fn main() {
	$for method in App.methods {
		$for param in method.params {
			$if param.name[0..1] == 'i' {
				println('${method.name} ${param.name}')
			}
			$if param.name[0..1] in ['n'] {
				println('${method.name} ${param.name}')
			}
		}
	}
}
