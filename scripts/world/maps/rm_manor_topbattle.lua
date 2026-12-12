return {
  version = "1.11",
  luaversion = "5.1",
  tiledversion = "1.12.2",
  class = "",
  orientation = "orthogonal",
  renderorder = "right-down",
  width = 32,
  height = 12,
  tilewidth = 40,
  tileheight = 40,
  nextlayerid = 9,
  nextobjectid = 63,
  properties = {
    ["music"] = "wind_highplace",
    ["name"] = "Scarlet Manor - The Top"
  },
  tilesets = {
    {
      name = "castle",
      firstgid = 1,
      filename = "../tilesets/castle.tsx",
      exportfilename = "../tilesets/castle.lua"
    }
  },
  layers = {
    {
      type = "imagelayer",
      image = "../../../assets/sprites/backgrounds/manor/bg_sky.png",
      id = 8,
      name = "background",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 0,
      parallaxy = 0,
      repeatx = false,
      repeaty = false,
      properties = {}
    },
    {
      type = "imagelayer",
      image = "../../../assets/sprites/backgrounds/manor/bg_battletop.png",
      id = 7,
      name = "background",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      repeatx = false,
      repeaty = false,
      properties = {}
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 3,
      name = "collision",
      class = "",
      visible = true,
      opacity = 0.5,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      objects = {
        {
          id = 2,
          name = "",
          type = "",
          shape = "rectangle",
          x = 0,
          y = 320,
          width = 680,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 3,
          name = "",
          type = "",
          shape = "rectangle",
          x = 1240,
          y = 320,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 7,
          name = "",
          type = "",
          shape = "rectangle",
          x = 0,
          y = 120,
          width = 680,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 24,
          name = "",
          type = "",
          shape = "rectangle",
          x = 1240,
          y = 120,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 25,
          name = "",
          type = "",
          shape = "polygon",
          x = 680,
          y = 320,
          width = 0,
          height = 0,
          rotation = 0,
          opacity = 1,
          visible = true,
          polygon = {
            { x = 0, y = 0 },
            { x = 0, y = 40 },
            { x = 560, y = 40 },
            { x = 560, y = 0 },
            { x = 520, y = 20 },
            { x = 40, y = 20 }
          },
          properties = {}
        },
        {
          id = 26,
          name = "",
          type = "",
          shape = "polygon",
          x = 680,
          y = 160,
          width = 0,
          height = 0,
          rotation = 0,
          opacity = 1,
          visible = true,
          polygon = {
            { x = 0, y = 0 },
            { x = 40, y = -53.3333 },
            { x = 80, y = -80 },
            { x = 480, y = -80 },
            { x = 520, y = -53.3333 },
            { x = 560, y = 0 },
            { x = 560, y = -120 },
            { x = 0, y = -120 }
          },
          properties = {}
        }
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 5,
      name = "objects",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      objects = {
        {
          id = 6,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 1160,
          y = 200,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "remilia",
            ["encounter"] = "remilia",
            ["enemy"] = "remilia",
            ["turn"] = true
          }
        },
        {
          id = 9,
          name = "transition",
          type = "",
          shape = "rectangle",
          x = -40,
          y = 160,
          width = 40,
          height = 160,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["map"] = "rm_lake_bridge",
            ["marker"] = "entry_right"
          }
        },
        {
          id = 14,
          name = "savepoint",
          type = "",
          shape = "rectangle",
          x = 80,
          y = 120,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 32,
          name = "transition",
          type = "",
          shape = "rectangle",
          x = 1280,
          y = 160,
          width = 40,
          height = 160,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["map"] = "rm_intro",
            ["marker"] = "spawn"
          }
        },
        {
          id = 55,
          name = "script",
          type = "",
          shape = "rectangle",
          x = 280,
          y = 160,
          width = 40,
          height = 160,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["cutscene"] = "remilia.encounter",
            ["once"] = false
          }
        },
        {
          id = 56,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 720,
          y = 200,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "koakuma"
          }
        },
        {
          id = 43,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 1160,
          y = 80,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "rin",
            ["cutscene"] = "remilia.rin",
            ["flagcheck"] = "encounter#remilia:done"
          }
        },
        {
          id = 44,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 1040,
          y = 80,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "kagerou",
            ["flagcheck"] = "encounter#remilia:done",
            ["text1"] = "{world_rm_manor_top_friendship_kagerou_1}",
            ["text2"] = "{world_rm_manor_top_friendship_kagerou_2}"
          }
        },
        {
          id = 45,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 880,
          y = 80,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "sekibanki",
            ["flagcheck"] = "encounter#remilia:done",
            ["text"] = "{world_rm_manor_top_friendship_sekibanki_body}"
          }
        },
        {
          id = 47,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 920,
          y = 240,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "cirno",
            ["cutscene"] = "remilia.cirno",
            ["flagcheck"] = "encounter#remilia:done"
          }
        },
        {
          id = 48,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 960,
          y = 240,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "cirno",
            ["flagcheck"] = "encounter#remilia:done",
            ["text"] = "{world_rm_manor_top_friendship_car}"
          }
        },
        {
          id = 49,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 840,
          y = 240,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "daiyousei",
            ["animation"] = "resting",
            ["flagcheck"] = "encounter#remilia:done",
            ["text"] = "* (看上去正在从重压中恢复...)"
          }
        },
        {
          id = 50,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 640,
          y = 160,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "sakuya",
            ["cutscene"] = "remilia.sakuya",
            ["flagcheck"] = "encounter#remilia:done"
          }
        },
        {
          id = 51,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 520,
          y = 160,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "yousei_red",
            ["flagcheck"] = "encounter#remilia:done",
            ["text"] = "{world_rm_manor_top_friendship_redyousei}"
          }
        },
        {
          id = 52,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 440,
          y = 160,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "yousei_blue",
            ["flagcheck"] = "encounter#remilia:done",
            ["text"] = "{world_rm_manor_top_friendship_blueyousei}"
          }
        },
        {
          id = 53,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 360,
          y = 160,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "goblin",
            ["flagcheck"] = "encounter#remilia:done",
            ["text"] = "{world_rm_manor_top_friendship_goblin}"
          }
        },
        {
          id = 62,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 240,
          y = 160,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "patchouli",
            ["flagcheck"] = "encounter#remilia:done",
            ["text1"] = "{world_rm_manor_top_friendship_muq_1}",
            ["text2"] = "{world_rm_manor_top_friendship_muq_2}",
            ["text3"] = "{world_rm_manor_top_friendship_muq_3}",
            ["text4"] = "{world_rm_manor_top_friendship_muq_4}"
          }
        },
        {
          id = 59,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 200,
          y = 160,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "koakuma",
            ["cutscene"] = "remilia.koakuma",
            ["flagcheck"] = "encounter#remilia:done"
          }
        },
        {
          id = 60,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 120,
          y = 200,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "rumia",
            ["flagcheck"] = "encounter#remilia:done",
            ["text"] = "{world_rm_manor_top_friendship_rumia}"
          }
        },
        {
          id = 57,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = -120,
          y = 120,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "giant_kedama",
            ["flagcheck"] = "encounter#remilia:done"
          }
        },
        {
          id = 46,
          name = "npc",
          type = "",
          shape = "rectangle",
          x = 960,
          y = 80,
          width = 40,
          height = 40,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["actor"] = "sekibanki",
            ["flagcheck"] = "encounter#remilia:done"
          }
        }
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 4,
      name = "markers",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      objects = {
        {
          id = 5,
          name = "camera",
          type = "",
          shape = "point",
          x = 960,
          y = 240,
          width = 0,
          height = 0,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 41,
          name = "camera2",
          type = "",
          shape = "point",
          x = 320,
          y = 240,
          width = 0,
          height = 0,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 8,
          name = "entry",
          type = "",
          shape = "point",
          x = 40,
          y = 240,
          width = 0,
          height = 0,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 28,
          name = "spawn",
          type = "",
          shape = "point",
          x = 100,
          y = 240,
          width = 0,
          height = 0,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 42,
          name = "camera3",
          type = "",
          shape = "point",
          x = 480,
          y = 240,
          width = 0,
          height = 0,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        }
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 8,
      name = "controllers",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      objects = {
        {
          id = 40,
          name = "toggle",
          type = "",
          shape = "point",
          x = 40,
          y = 40,
          width = 0,
          height = 0,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["flag"] = "friendship",
            ["inverted"] = true,
            ["target1"] = { id = 55 },
            ["target2"] = { id = 56 },
            ["target3"] = { id = 6 },
            ["target4"] = { id = 14 },
            ["value"] = false
          }
        }
      }
    }
  }
}
