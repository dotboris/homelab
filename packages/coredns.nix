{...}: {
  perSystem = {pkgs, ...}: {
    packages.coredns = pkgs.coredns.override {
      externalPlugins = [
        {
          name = "blocklist";
          repo = "github.com/relekang/coredns-blocklist";
          version = "v1.13.7";
          position.before = "forward";
        }
      ];
      vendorHash = "sha256-aNXVa0rt4S8TCwJxs2i5KorNIlmYkJ23xuk37EmSrHw=";
    };
  };
}
