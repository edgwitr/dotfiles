{ myname, ... }:
{
  wsl = {
    enable = true;
    defaultUser = myname;
    wslConf = {
      interop.appendWindowsPath = false;
    };
  };
}
