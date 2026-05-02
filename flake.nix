# This file just exists to make the this repo's subflakes work.
# I don't really understand relative path references,
# it's possible I'm doing something wrong here.
# I just wanted `flake-b` to be able to reference `flake-a`
# without putting them in separate repos.
{
  outputs = _: {};
}
