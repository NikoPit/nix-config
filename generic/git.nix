{ config, ... }:

let
  makeCredHelper =
    { username, password }:
    "!f() { echo username=${username}; echo password=${password}; }; f";

  githubUsername = "NikoPit";
  githubToken = "$(cat ${config.sops.secrets.github-token.path})";

  githubCredHelper = makeCredHelper {
    username = githubUsername;
    password = githubToken;
  };
in
{
  sops.secrets.github-token = { };

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "elysia";
        email = "3302843873@qq.com";
      };

      credential."https://github.com".helper = githubCredHelper;
    };
  };
}
