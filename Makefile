.PHONY: install shell git brew activate ghostty

install: shell git brew ghostty

shell:
	mkdir -p $(HOME)/script/functions
	cp home/.zshrc $(HOME)/.zshrc
	cp home/.zlogin $(HOME)/.zlogin
	@if echo "$$(hostname -s)" | grep -qi "3play"; then \
		cp local/3play/.zlogin.local $(HOME)/.zlogin.local; \
		echo ""; \
		echo "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"; \
		echo "!!! WARNING: app3-specific local dotfile additions were overwritten. !!!"; \
		echo "!!! Re-run the app3 dev setup script now to restore local additions. !!!"; \
		echo "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"; \
		echo ""; \
	fi
	cp home/gitprompt $(HOME)/script/gitprompt
	cp home/functions/* $(HOME)/script/functions/

git:
	cp home/.gitconfig $(HOME)/.gitconfig

brew:
	cp home/Brewfile $(HOME)/Brewfile

ghostty:
	mkdir -p $(HOME)/.config/ghostty
	cp home/.config/ghostty/config $(HOME)/.config/ghostty/config

activate: shell
	source $(HOME)/.zlogin
