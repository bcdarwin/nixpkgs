{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pythonOlder,
  pytest,
  hatchling,
  hatch-vcs,
  aiohttp,
  # dependencies
  lazy-loader,
  numpy,
  packaging,
  pillow,
  pygltflib,
  scipy,
  # nativeCheckInputs
  xlib,
  xvfb-run,
  # optional-dependencies
  dipy,
  matplotlib,
  nibabel,
  numba,
}:

buildPythonPackage rec {
  pname = "fury";
  version = "2.2.0";
  pyproject = true;

  disabled = pythonOlder "3.8";

  src = fetchFromGitHub {
    owner = "fury-gl";
    repo = pname;
    tag = "v${version}";
    hash = "sha256-vixgqw+6RVpEsy4eCAijt1ukn1ELtzE93nFICsK3iyI=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  dependencies = [
    aiohttp
    glfw
    lazy-loader
    numpy
    packaging
    pillow
    polyxios
    pygfx
    scipy
  ];

  passthru.optional-dependencies = {
    compute = [ numba ];
    medical = [
      dipy
      nibabel
    ];
    plot = [ matplotlib ];
    window = [
      #imgui_bundle
      #pyside6
      #jupyter-rfb
    ];
  };

  #nativeCheckInputs = [ pytest xvfb-run xlib ];  # TODO are dipy/matplotlib needed?
  #doCheck = false;  # segfaults; maybe doesn't properly detect missing X server? see https://fury.gl/stable/installation.html
  #dontUsePytestXdist = true;  # doesn't help
  #checkPhase = ''
  #  runHook preCheck
  #  xvfb-run -s "-screen 0 1920x1080x24" python3 -m pytest fury
  #  runHook postCheck
  #'';

  pythonImportsCheck = [
    "fury"
    "fury.actor"
    "fury.colormap"
    "fury.convert"
    "fury.data"
    "fury.decorators"
    "fury.deprecator"
    "fury.gltf"
    "fury.io"
    "fury.layout"
    "fury.lib"
    "fury.material"
    "fury.molecular"
    "fury.pick"
    "fury.primitive"
    "fury.shaders"
    "fury.stream"
    "fury.transform"
    "fury.ui"
    "fury.utils"
    "fury.window"
  ];

  meta = with lib; {
    description = "Library for scientific visualization in Python";
    homepage = "https://fury.gl";
    license = licenses.bsd3;
    maintainers = with maintainers; [ bcdarwin ];
  };
}
