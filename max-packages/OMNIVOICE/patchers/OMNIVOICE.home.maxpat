{
  "patcher": {
    "fileversion": 1,
    "appversion": { "major": 9, "minor": 1, "revision": 2, "architecture": "x64", "modernui": 1 },
    "classnamespace": "box",
    "rect": [ 100.0, 100.0, 900.0, 500.0 ],
    "bglocked": 0,
    "openinpresentation": 0,
    "default_fontsize": 12.0,
    "default_fontface": 0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [ 15.0, 15.0 ],
    "toolbarvisible": 1,
    "boxes": [
      { "box": { "id": "obj-1", "maxclass": "comment", "text": "Node for Max starter (TypeScript). 1) click npm install 2) click build 3) click start 4) send 'ping' to see 'pong' in Max console.", "patching_rect": [ 30.0, 20.0, 820.0, 40.0 ] } },

      { "box": { "id": "obj-2", "maxclass": "newobj", "text": "node.script @watch 1", "patching_rect": [ 30.0, 80.0, 160.0, 22.0 ] } },

      { "box": { "id": "obj-3", "maxclass": "message", "text": "script npm install", "patching_rect": [ 30.0, 120.0, 120.0, 22.0 ] } },
      { "box": { "id": "obj-4", "maxclass": "message", "text": "script npm run build", "patching_rect": [ 160.0, 120.0, 140.0, 22.0 ] } },
      { "box": { "id": "obj-5", "maxclass": "message", "text": "script start", "patching_rect": [ 310.0, 120.0, 80.0, 22.0 ] } },
      { "box": { "id": "obj-6", "maxclass": "message", "text": "ping 1 2 3", "patching_rect": [ 400.0, 120.0, 90.0, 22.0 ] } },

      { "box": { "id": "obj-7", "maxclass": "comment", "text": "Set the script path once (relative to the package): misc/n4m/dist/index.js", "patching_rect": [ 30.0, 165.0, 420.0, 20.0 ] } },
      { "box": { "id": "obj-8", "maxclass": "message", "text": "script misc/n4m/dist/index.js", "patching_rect": [ 30.0, 190.0, 210.0, 22.0 ] } }
    ],
    "lines": [
      { "patchline": { "source": [ "obj-3", 0 ], "destination": [ "obj-2", 0 ] } },
      { "patchline": { "source": [ "obj-4", 0 ], "destination": [ "obj-2", 0 ] } },
      { "patchline": { "source": [ "obj-5", 0 ], "destination": [ "obj-2", 0 ] } },
      { "patchline": { "source": [ "obj-6", 0 ], "destination": [ "obj-2", 0 ] } },
      { "patchline": { "source": [ "obj-8", 0 ], "destination": [ "obj-2", 0 ] } }
    ],
    "autosave": 0
  }
}
