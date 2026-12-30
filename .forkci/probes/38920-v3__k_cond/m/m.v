module m

import a.lib

pub struct Box {
pub:
	f int = if lib.Kind.two == lib.Kind.one { 1 } else { 2 }
}
