hostname := `hostname -s`

switch host=hostname *args:
  nh os switch --ask .#{{hostname}} {{args}}
test host=hostname *args:
  nh os test --ask .#{{hostname}} {{args}}
boot host=hostname *args:
  nh os boot --ask .#{{hostname}} {{args}}
bump:
  nix flake update
ci:
  nix fmt 
  nix flake check
write:
  nix run .#write-flake
secret:
  sops secrets.yaml
