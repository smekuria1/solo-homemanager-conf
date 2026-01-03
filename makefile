.PHONY: update
update:
		home-manager switch --flake .#solomonmekuria

.PHONY: clean
clean:
		nix-collect-garbage -d
