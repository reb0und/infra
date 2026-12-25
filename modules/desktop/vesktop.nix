{ pkgs, config, home, inputs, ... }:

let
	unstable = import inputs.nixpkgs-unstable {
		system = pkgs.stdenv.hostPlatform.system;
	};
in
{
	programs.vesktop = {
		enable = true;
		package = unstable.vesktop;
	};
}
