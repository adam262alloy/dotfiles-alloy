DOTFILES_DIR = "${HOME}/.dotfiles"
COMPLETIONS_DIR = ${DOTFILES_DIR}/completions
DEBUG ?=  false

.PHONY: hello symlink brew_install mise_install completions krew_install

all: symlink brew_install mise_install krew_install

hello:
	@echo "Hello World"

symlink:
	@echo "\nSymlinking dotfiles to HOME and/or HOME/.config directories."

	@ln -sfv "${DOTFILES_DIR}/.aws/config" ~/.aws/config

	mkdir -p ~/.codex/rules
	@ln -sfv "${DOTFILES_DIR}/.codex/codex/AGENTS.md" ~/.codex
	@ln -sfv "${DOTFILES_DIR}/.codex/codex/config.toml" ~/.codex
	@ln -sfv "${DOTFILES_DIR}/.codex/rules/deploy.rules" ~/.codex/rules
	
	@ln -sfv "${DOTFILES_DIR}/.docker/config.json" ~/.docker/config.json
	@ln -sfv "${DOTFILES_DIR}/.editorconfig" ~
	@ln -sfv "${DOTFILES_DIR}/.gitconfig" ~
	@ln -sfv "${DOTFILES_DIR}/.gitignore" ~
	@ln -sfv "${DOTFILES_DIR}/mise.toml" ~
	@ln -sfv "${DOTFILES_DIR}/.terraformrc" ~
	@ln -sfv "${DOTFILES_DIR}/.zprofile" ~
	@ln -sfv "${DOTFILES_DIR}/.zshrc" ~

	@mkdir -p ~/.zfunc
	@ln -sfv "${DOTFILES_DIR}/.zfunc/_poetry" ~/.zfunc
	@ln -sfv "${DOTFILES_DIR}/starship.toml" ~/.config/starship.toml
	

brew_install:
	@echo "Installing brew packages"
	DEBUG=${DEBUG} "${DOTFILES_DIR}/scripts/brew_install"

mise_install:
	@echo "Installing mise plugins and packages"
	DEBUG=${DEBUG} mise install
	$(MAKE) completions

completions:
	@mkdir -p "${COMPLETIONS_DIR}"
	argo completion zsh > "${COMPLETIONS_DIR}/_argo.tmp"
	@mv "${COMPLETIONS_DIR}/_argo.tmp" "${COMPLETIONS_DIR}/_argo"
	argocd completion zsh > "${COMPLETIONS_DIR}/_argocd.tmp"
	@mv "${COMPLETIONS_DIR}/_argocd.tmp" "${COMPLETIONS_DIR}/_argocd"
	eksctl completion zsh > "${COMPLETIONS_DIR}/_eksctl.tmp"
	@mv "${COMPLETIONS_DIR}/_eksctl.tmp" "${COMPLETIONS_DIR}/_eksctl"
	helm completion zsh > "${COMPLETIONS_DIR}/_helm.tmp"
	@mv "${COMPLETIONS_DIR}/_helm.tmp" "${COMPLETIONS_DIR}/_helm"
	istioctl completion zsh > "${COMPLETIONS_DIR}/_istioctl.tmp"
	@mv "${COMPLETIONS_DIR}/_istioctl.tmp" "${COMPLETIONS_DIR}/_istioctl"
	kind completion zsh > "${COMPLETIONS_DIR}/_kind.tmp"
	@mv "${COMPLETIONS_DIR}/_kind.tmp" "${COMPLETIONS_DIR}/_kind"
	kubectl completion zsh > "${COMPLETIONS_DIR}/_kubectl.tmp"
	@mv "${COMPLETIONS_DIR}/_kubectl.tmp" "${COMPLETIONS_DIR}/_kubectl"
	stern --completion=zsh > "${COMPLETIONS_DIR}/_stern.tmp"
	@mv "${COMPLETIONS_DIR}/_stern.tmp" "${COMPLETIONS_DIR}/_stern"
	mise completion zsh > "${COMPLETIONS_DIR}/_mise.tmp"
	@mv "${COMPLETIONS_DIR}/_mise.tmp" "${COMPLETIONS_DIR}/_mise"

krew_install:
	@echo "Installing krew plugins"
	DEBUG=${DEBUG} "${DOTFILES_DIR}/scripts/krew_install"
