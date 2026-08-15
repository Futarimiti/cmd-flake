{
  lib,
  stdenv,

  pname ? "cmd",
  version,
  src,
}:

stdenv.mkDerivation {
  inherit pname version src;

  makeFlags = [
    "PREFIX=$(out)"
    "CC=${stdenv.cc.targetPrefix}cc"
  ];

  preInstall = ''
    mkdir -p $out/bin
  '';

  postInstall = ''
    # also ship AUTOEXEC.BAT for COMMAND.COM users
    install -Dm644 AUTOEXEC.BAT $out/share/cmd/AUTOEXEC.BAT
  '';

  meta = {
    description = "cmd.exe, now on UNIX";
    homepage = "https://github.com/ChenPi11/cmd";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
    mainProgram = "cmd";
  };
}
