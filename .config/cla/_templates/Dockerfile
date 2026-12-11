FROM opensuse/tumbleweed

ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

COPY --from=install_scripts . /usr/local/bin/

# Install dependencies
RUN zypper refresh && \
    { zypper --non-interactive dup || [ $? -eq 107 ]; } && \
    zypper install -y \
      ShellCheck \
      awk \
      bash \
      bun \
      ca-certificates \
      diffutils \
      envsubst \
      fd \
      file \
      findutils \
      gcc gcc-c++ \
      git \
      go \
      jq \
      libatomic1 \
      luajit-lpeg \
      make \
      neovim \
      nodejs \
      npm \
      opentofu \
      python3 \
      ripgrep \
      sqlite3 \
      tar \
      tree \
      tree-sitter \
      unzip \
      which \
      xz \
      yq \
      zip \
      zsh \
    && zypper clean -a

RUN useradd cla -m -s /bin/zsh

# Comment/uncomment below
# RUN cla_install_antigravity.sh
RUN cla_install_browser_test_kit.sh
RUN cla_install_claude_code.sh
# RUN cla_install_cline.sh
# RUN cla_install_codex.sh
# RUN cla_install_copilot_cli.sh
# RUN cla_install_flutter.sh
# RUN cla_install_grok.sh
# RUN cla_install_hermes.sh
# RUN cla_install_junie.sh
# RUN cla_install_kilo.sh
# RUN cla_install_kiro.sh
# RUN cla_install_opencode.sh
# RUN cla_install_pi.sh
RUN cla_install_pnpm.sh
RUN cla_install_samporapeli_dotfiles.sh
# RUN cla_install_vibe.sh

ENV DO_NOT_TRACK=1
ENV PI_OFFLINE=1
ENV JUNIE_SHARE_ANONYMOUS_STATISTICS=false

ENV PATH="/home/cla/.local/bin:$PATH"
ENV PATH="/home/cla/.opencode/bin:$PATH"
ENV PATH="/home/cla/.kilo/bin:$PATH"

USER cla

# Set up working directory
WORKDIR /workspace

CMD ["/bin/zsh"]
