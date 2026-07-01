#!/usr/bin/env python3
"""Generate Divine Advocacy.xcodeproj/project.pbxproj"""

import hashlib
import os
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
APP_DIR = ROOT / "Divine Advocacy"
PROJECT_NAME = "Divine Advocacy"
BUNDLE_ID = "com.divineadvocacy.app"

swift_files = sorted(APP_DIR.rglob("*.swift"))
resource_files = [
    APP_DIR / "Resources" / "ScriptureData.json",
    APP_DIR / "Resources" / "Assets.xcassets",
    APP_DIR / "Info.plist",
]

def uid(seed: str) -> str:
    return hashlib.md5(seed.encode()).hexdigest()[:24].upper()

file_refs = {}
build_files = {}
groups = {}

def ref_id(path: Path) -> str:
    return uid(f"ref:{path}")

def build_id(path: Path) -> str:
    return uid(f"build:{path}")

def group_id(path: Path) -> str:
    return uid(f"group:{path}")

# IDs for main objects
project_id = uid("project")
main_group_id = uid("main_group")
products_group_id = uid("products_group")
target_id = uid("target")
sources_phase_id = uid("sources_phase")
resources_phase_id = uid("resources_phase")
frameworks_phase_id = uid("frameworks_phase")
native_target_id = uid("native_target")
config_list_project_id = uid("config_list_project")
config_list_target_id = uid("config_list_target")
debug_config_project_id = uid("debug_config_project")
release_config_project_id = uid("release_config_project")
debug_config_target_id = uid("debug_config_target")
release_config_target_id = uid("release_config_target")
app_product_ref_id = uid("app_product_ref")

for f in swift_files:
    file_refs[f] = ref_id(f)
    build_files[f] = build_id(f)

for f in resource_files:
    file_refs[f] = ref_id(f)
    if f.suffix != ".plist":
        build_files[f] = build_id(f)

# Build group hierarchy
all_dirs = {APP_DIR}
for f in swift_files + resource_files:
    all_dirs.update(f.parents)
all_dirs = sorted(all_dirs, key=lambda p: len(p.parts), reverse=True)

for d in all_dirs:
    if d == ROOT:
        continue
    groups[d] = group_id(d)

lines = []
def w(s=""):
    lines.append(s)

w('// !$*UTF8*$!')
w('{')
w('\tarchiveVersion = 1;')
w('\tclasses = {')
w('\t};')
w('\tobjectVersion = 56;')
w('\tobjects = {')

# PBXBuildFile
w('\n/* Begin PBXBuildFile section */')
for f in swift_files:
    w(f'\t\t{build_files[f]} /* {f.name} in Sources */ = {{isa = PBXBuildFile; fileRef = {file_refs[f]} /* {f.name} */; }};')
for f in resource_files:
    if f.suffix != ".plist":
        w(f'\t\t{build_files[f]} /* {f.name} in Resources */ = {{isa = PBXBuildFile; fileRef = {file_refs[f]} /* {f.name} */; }};')
w('/* End PBXBuildFile section */')

# PBXFileReference
w('\n/* Begin PBXFileReference section */')
w(f'\t\t{app_product_ref_id} /* {PROJECT_NAME}.app */ = {{isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = "{PROJECT_NAME}.app"; sourceTree = BUILT_PRODUCTS_DIR; }};')
for f in swift_files + resource_files:
    rel = f.relative_to(ROOT)
    if f.suffix == ".swift":
        w(f'\t\t{file_refs[f]} /* {f.name} */ = {{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = {f.name}; sourceTree = "<group>"; }};')
    elif f.suffix == ".json":
        w(f'\t\t{file_refs[f]} /* {f.name} */ = {{isa = PBXFileReference; lastKnownFileType = text.json; path = {f.name}; sourceTree = "<group>"; }};')
    elif f.suffix == ".plist":
        w(f'\t\t{file_refs[f]} /* {f.name} */ = {{isa = PBXFileReference; lastKnownFileType = text.plist.xml; path = {f.name}; sourceTree = "<group>"; }};')
    elif f.name.endswith(".xcassets"):
        w(f'\t\t{file_refs[f]} /* {f.name} */ = {{isa = PBXFileReference; lastKnownFileType = folder.assetcatalog; path = {f.name}; sourceTree = "<group>"; }};')
w('/* End PBXFileReference section */')

# PBXFrameworksBuildPhase
w('\n/* Begin PBXFrameworksBuildPhase section */')
w(f'\t\t{frameworks_phase_id} /* Frameworks */ = {{')
w('\t\t\tisa = PBXFrameworksBuildPhase;')
w('\t\t\tbuildActionMask = 2147483647;')
w('\t\t\tfiles = (')
w('\t\t\t);')
w('\t\t\trunOnlyForDeploymentPostprocessing = 0;')
w('\t\t};')
w('/* End PBXFrameworksBuildPhase section */')

# PBXGroup
w('\n/* Begin PBXGroup section */')
w(f'\t\t{products_group_id} /* Products */ = {{')
w('\t\t\tisa = PBXGroup;')
w('\t\t\tchildren = (')
w(f'\t\t\t\t{app_product_ref_id} /* {PROJECT_NAME}.app */,')
w('\t\t\t);')
w('\t\t\tname = Products;')
w('\t\t\tsourceTree = "<group>";')
w('\t\t};')

w(f'\t\t{main_group_id} = {{')
w('\t\t\tisa = PBXGroup;')
w('\t\t\tchildren = (')
w(f'\t\t\t\t{group_id(APP_DIR)} /* {PROJECT_NAME} */,')
w(f'\t\t\t\t{products_group_id} /* Products */,')
w('\t\t\t);')
w('\t\t\tsourceTree = "<group>";')
w('\t\t};')

for d in sorted(all_dirs, key=lambda p: len(p.parts)):
    if d == ROOT:
        continue
    children = []
    for child in sorted(d.iterdir()):
        if child.is_dir() and child in groups:
            children.append((group_id(child), child.name))
        elif child.is_file() and child in file_refs:
            children.append((file_refs[child], child.name))
    w(f'\t\t{group_id(d)} /* {d.name} */ = {{')
    w('\t\t\tisa = PBXGroup;')
    w('\t\t\tchildren = (')
    for cid, name in children:
        w(f'\t\t\t\t{cid} /* {name} */,')
    w('\t\t\t);')
    if d == APP_DIR:
        w(f'\t\t\tpath = "{PROJECT_NAME}";')
    else:
        w(f'\t\t\tpath = {d.name};')
    w('\t\t\tsourceTree = "<group>";')
    w('\t\t};')

w('/* End PBXGroup section */')

# PBXNativeTarget
w('\n/* Begin PBXNativeTarget section */')
w(f'\t\t{native_target_id} /* {PROJECT_NAME} */ = {{')
w('\t\t\tisa = PBXNativeTarget;')
w(f'\t\t\tbuildConfigurationList = {config_list_target_id} /* Build configuration list for PBXNativeTarget "{PROJECT_NAME}" */;')
w('\t\t\tbuildPhases = (')
w(f'\t\t\t\t{sources_phase_id} /* Sources */,')
w(f'\t\t\t\t{frameworks_phase_id} /* Frameworks */,')
w(f'\t\t\t\t{resources_phase_id} /* Resources */,')
w('\t\t\t);')
w('\t\t\tbuildRules = (')
w('\t\t\t);')
w('\t\t\tdependencies = (')
w('\t\t\t);')
w(f'\t\t\tname = "{PROJECT_NAME}";')
w(f'\t\t\tproductName = "{PROJECT_NAME}";')
w(f'\t\t\tproductReference = {app_product_ref_id} /* {PROJECT_NAME}.app */;')
w('\t\t\tproductType = "com.apple.product-type.application";')
w('\t\t};')
w('/* End PBXNativeTarget section */')

# PBXProject
w('\n/* Begin PBXProject section */')
w(f'\t\t{project_id} /* Project object */ = {{')
w('\t\t\tisa = PBXProject;')
w('\t\t\tattributes = {')
w('\t\t\t\tBuildIndependentTargetsInParallel = 1;')
w('\t\t\t\tLastSwiftUpdateCheck = 1500;')
w('\t\t\t\tLastUpgradeCheck = 1500;')
w('\t\t\t\tTargetAttributes = {')
w(f'\t\t\t\t\t{native_target_id} = {{')
w('\t\t\t\t\t\tCreatedOnToolsVersion = 15.0;')
w('\t\t\t\t\t};')
w('\t\t\t\t};')
w('\t\t\t};')
w(f'\t\t\tbuildConfigurationList = {config_list_project_id} /* Build configuration list for PBXProject "{PROJECT_NAME}" */;')
w('\t\t\tcompatibilityVersion = "Xcode 14.0";')
w('\t\t\tdevelopmentRegion = en;')
w('\t\t\thasScannedForEncodings = 0;')
w('\t\t\tknownRegions = (')
w('\t\t\t\ten,')
w('\t\t\t\tBase,')
w('\t\t\t);')
w(f'\t\t\tmainGroup = {main_group_id};')
w(f'\t\t\tproductRefGroup = {products_group_id} /* Products */;')
w('\t\t\tprojectDirPath = "";')
w('\t\t\tprojectRoot = "";')
w('\t\t\ttargets = (')
w(f'\t\t\t\t{native_target_id} /* {PROJECT_NAME} */,')
w('\t\t\t);')
w('\t\t};')
w('/* End PBXProject section */')

# PBXResourcesBuildPhase
w('\n/* Begin PBXResourcesBuildPhase section */')
w(f'\t\t{resources_phase_id} /* Resources */ = {{')
w('\t\t\tisa = PBXResourcesBuildPhase;')
w('\t\t\tbuildActionMask = 2147483647;')
w('\t\t\tfiles = (')
for f in resource_files:
    if f.suffix != ".plist":
        w(f'\t\t\t\t{build_files[f]} /* {f.name} in Resources */,')
w('\t\t\t);')
w('\t\t\trunOnlyForDeploymentPostprocessing = 0;')
w('\t\t};')
w('/* End PBXResourcesBuildPhase section */')

# PBXSourcesBuildPhase
w('\n/* Begin PBXSourcesBuildPhase section */')
w(f'\t\t{sources_phase_id} /* Sources */ = {{')
w('\t\t\tisa = PBXSourcesBuildPhase;')
w('\t\t\tbuildActionMask = 2147483647;')
w('\t\t\tfiles = (')
for f in swift_files:
    w(f'\t\t\t\t{build_files[f]} /* {f.name} in Sources */,')
w('\t\t\t);')
w('\t\t\trunOnlyForDeploymentPostprocessing = 0;')
w('\t\t};')
w('/* End PBXSourcesBuildPhase section */')

# XCBuildConfiguration
w('\n/* Begin XCBuildConfiguration section */')
for cfg_id, name, is_target in [
    (debug_config_project_id, "Debug", False),
    (release_config_project_id, "Release", False),
    (debug_config_target_id, "Debug", True),
    (release_config_target_id, "Release", True),
]:
    w(f'\t\t{cfg_id} /* {name} */ = {{')
    w('\t\t\tisa = XCBuildConfiguration;')
    w('\t\t\tbuildSettings = {')
    if is_target:
        w(f'\t\t\t\tASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;')
        w(f'\t\t\t\tCODE_SIGN_STYLE = Automatic;')
        w(f'\t\t\t\tCURRENT_PROJECT_VERSION = 1;')
        w(f'\t\t\t\tGENERATE_INFOPLIST_FILE = YES;')
        w(f'\t\t\t\tINFOPLIST_FILE = "Divine Advocacy/Info.plist";')
        w(f'\t\t\t\tINFOPLIST_KEY_CFBundleDisplayName = "Divine Advocacy";')
        w(f'\t\t\t\tINFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES;')
        w(f'\t\t\t\tINFOPLIST_KEY_UILaunchScreen_Generation = YES;')
        w(f'\t\t\t\tINFOPLIST_KEY_UISupportedInterfaceOrientations_iPad = "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";')
        w(f'\t\t\t\tINFOPLIST_KEY_UISupportedInterfaceOrientations_iPhone = UIInterfaceOrientationPortrait;')
        w(f'\t\t\t\tIPHONEOS_DEPLOYMENT_TARGET = 17.0;')
        w(f'\t\t\t\tLD_RUNPATH_SEARCH_PATHS = (')
        w(f'\t\t\t\t\t"$(inherited)",')
        w(f'\t\t\t\t\t"@executable_path/Frameworks",')
        w(f'\t\t\t\t);')
        w(f'\t\t\t\tMARKETING_VERSION = 1.0.0;')
        w(f'\t\t\t\tPRODUCT_BUNDLE_IDENTIFIER = {BUNDLE_ID};')
        w(f'\t\t\t\tPRODUCT_NAME = "$(TARGET_NAME)";')
        w(f'\t\t\t\tSWIFT_EMIT_LOC_STRINGS = YES;')
        w(f'\t\t\t\tSWIFT_VERSION = 5.9;')
        w(f'\t\t\t\tTARGETED_DEVICE_FAMILY = "1,2";')
    else:
        w('\t\t\t\tALWAYS_SEARCH_USER_PATHS = NO;')
        w('\t\t\t\tCLANG_ENABLE_MODULES = YES;')
        w('\t\t\t\tCOPY_PHASE_STRIP = NO;')
        w('\t\t\t\tDEBUG_INFORMATION_FORMAT = dwarf;')
        w('\t\t\t\tENABLE_TESTABILITY = YES;')
        w('\t\t\t\tGCC_DYNAMIC_NO_PIC = NO;')
        w('\t\t\t\tIPHONEOS_DEPLOYMENT_TARGET = 17.0;')
        w('\t\t\t\tONLY_ACTIVE_ARCH = YES;')
        w('\t\t\t\tSDKROOT = iphoneos;')
        w('\t\t\t\tSWIFT_ACTIVE_COMPILATION_CONDITIONS = DEBUG;')
        w('\t\t\t\tSWIFT_OPTIMIZATION_LEVEL = "-Onone";')
        if name == "Release":
            w('\t\t\t\tDEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";')
            w('\t\t\t\tENABLE_NS_ASSERTIONS = NO;')
            w('\t\t\t\tSWIFT_COMPILATION_MODE = wholemodule;')
    w('\t\t\t};')
    w(f'\t\t\tname = {name};')
    w('\t\t};')
w('/* End XCBuildConfiguration section */')

# XCConfigurationList
w('\n/* Begin XCConfigurationList section */')
w(f'\t\t{config_list_project_id} /* Build configuration list for PBXProject "{PROJECT_NAME}" */ = {{')
w('\t\t\tisa = XCConfigurationList;')
w('\t\t\tbuildConfigurations = (')
w(f'\t\t\t\t{debug_config_project_id} /* Debug */,')
w(f'\t\t\t\t{release_config_project_id} /* Release */,')
w('\t\t\t);')
w('\t\t\tdefaultConfigurationIsVisible = 0;')
w('\t\t\tdefaultConfigurationName = Release;')
w('\t\t};')
w(f'\t\t{config_list_target_id} /* Build configuration list for PBXNativeTarget "{PROJECT_NAME}" */ = {{')
w('\t\t\tisa = XCConfigurationList;')
w('\t\t\tbuildConfigurations = (')
w(f'\t\t\t\t{debug_config_target_id} /* Debug */,')
w(f'\t\t\t\t{release_config_target_id} /* Release */,')
w('\t\t\t);')
w('\t\t\tdefaultConfigurationIsVisible = 0;')
w('\t\t\tdefaultConfigurationName = Release;')
w('\t\t};')
w('/* End XCConfigurationList section */')

w('\t};')
w(f'\trootObject = {project_id} /* Project object */;')
w('}')

out_dir = ROOT / f"{PROJECT_NAME}.xcodeproj"
out_dir.mkdir(exist_ok=True)
(out_dir / "project.pbxproj").write_text("\n".join(lines) + "\n")
print(f"Generated {out_dir / 'project.pbxproj'}")
print(f"Swift files: {len(swift_files)}")
