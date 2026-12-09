{
	"patcher" : {
		"fileversion" : 1,
		"appversion" : {
			"major" : 9,
			"minor" : 0,
			"revision" : 3,
			"architecture" : "x64",
			"modernui" : 1
		},
		"classnamespace" : "box",
		"rect" : [ 239.0, 218.0, 1000.0, 780.0 ],
		"openinpresentation" : 1,
		"gridsize" : [ 15.0, 15.0 ],
		"boxes" : [
			{
				"box" : {
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-4",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "prams.maxpat",
					"numinlets" : 0,
					"numoutlets" : 0,
					"offset" : [ 0.0, 0.0 ],
					"patching_rect" : [ 0.0, 0.0, 320.0, 152.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 0.0, 0.0, 320.0, 152.0 ],
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-3",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "band1route.maxpat",
					"numinlets" : 0,
					"numoutlets" : 0,
					"offset" : [ 0.0, 0.0 ],
					"patching_rect" : [ 3.0, 160.0, 317.0, 152.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 3.0, 160.0, 317.0, 152.0 ],
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"id" : "obj-257",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 638.0, 86.0, 73.0, 22.0 ],
					"text" : "s ---outstate"
				}
			},
			{
				"box" : {
					"id" : "obj-169",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 549.0, 86.0, 65.0, 22.0 ],
					"text" : "s ---instate"
				}
			},
			{
				"box" : {
					"id" : "obj-309",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "", "" ],
					"patching_rect" : [ 549.0, 55.0, 151.5, 22.0 ],
					"saved_object_attributes" : {
						"mode" : 0
					},
					"text" : "hover"
				}
			},
			{
				"box" : {
					"id" : "obj-2",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 549.0, 202.0, 67.0, 22.0 ],
					"save" : [ "#N", "thispatcher", ";", "#Q", "end", ";" ],
					"text" : "thispatcher"
				}
			},
			{
				"box" : {
					"comment" : "",
					"id" : "obj-1",
					"index" : 0,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 549.0, 161.0, 30.0, 30.0 ]
				}
			}
		],
		"lines" : [
			{
				"patchline" : {
					"destination" : [ "obj-2", 0 ],
					"source" : [ "obj-1", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-169", 0 ],
					"source" : [ "obj-309", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-257", 0 ],
					"source" : [ "obj-309", 2 ]
				}
			}
		],
		"originid" : "pat-1402",
		"parameters" : {
			"obj-3::obj-104" : [ "xDUMMY1to", "Band 1 To", 0 ],
			"obj-3::obj-11" : [ "live.toggle[2]", "live.toggle", 0 ],
			"obj-3::obj-15" : [ "xDUMMY4to", "Band 4 To", 0 ],
			"obj-3::obj-17" : [ "live.toggle[3]", "live.toggle", 0 ],
			"obj-3::obj-19" : [ "xDUMMY3to", "Band 3 To", 0 ],
			"obj-3::obj-2" : [ "live.toggle[1]", "live.toggle", 0 ],
			"obj-3::obj-25" : [ "live.toggle[4]", "live.toggle", 0 ],
			"obj-3::obj-27" : [ "xDUMMY8to", "Band 8 To", 0 ],
			"obj-3::obj-29" : [ "live.toggle[5]", "live.toggle", 0 ],
			"obj-3::obj-31" : [ "xDUMMY7to", "Band 7 To", 0 ],
			"obj-3::obj-35" : [ "live.toggle[6]", "live.toggle", 0 ],
			"obj-3::obj-37" : [ "live.toggle", "live.toggle", 0 ],
			"obj-3::obj-38" : [ "xDUMMY6to", "Band 6 To", 0 ],
			"obj-3::obj-4" : [ "xDUMMY2to", "Band 2 To", 0 ],
			"obj-3::obj-40" : [ "live.toggle[7]", "live.toggle", 0 ],
			"obj-3::obj-42" : [ "xDUMMY5to", "Band 5 To", 0 ],
			"obj-3::obj-46" : [ "live.toggle[8]", "live.toggle", 0 ],
			"obj-3::obj-48" : [ "xDUMMY9to", "Band 9 To", 0 ],
			"obj-3::obj-51" : [ "live.toggle[9]", "live.toggle", 0 ],
			"obj-3::obj-53" : [ "xDUMMY0to", "Band 10 To", 0 ],
			"obj-4::obj-1" : [ "Tilt", "Tilt", 0 ],
			"obj-4::obj-105" : [ "Gem Mod Amount[2]", "Gem Mod Amount", 0 ],
			"obj-4::obj-137" : [ "Gem Mod Amount[3]", "Gem Mod Amount", 0 ],
			"obj-4::obj-17" : [ "live.slider[29]", "Gate", 0 ],
			"obj-4::obj-173" : [ "Gem Mod Amount[4]", "Gem Mod Amount", 0 ],
			"obj-4::obj-205" : [ "Gem Mod Amount[5]", "Gem Mod Amount", 0 ],
			"obj-4::obj-236" : [ "Gem Mod Amount[6]", "Gem Mod Amount", 0 ],
			"obj-4::obj-257" : [ "live.slider[1]", "Perc", 0 ],
			"obj-4::obj-258" : [ "live.slider[7]", "Blur", 0 ],
			"obj-4::obj-303" : [ "Gem Mod Amount", "Gem Mod Amount", 0 ],
			"obj-4::obj-31" : [ "Gem Mod Phase[1]", "Gem Mod Phase", 0 ],
			"obj-4::obj-333" : [ "Gem Mod Phase", "Gem Mod Phase", 0 ],
			"obj-4::obj-49" : [ "live.slider[25]", "Focus", 0 ],
			"obj-4::obj-64" : [ "live.slider[6]", "Threshold", 0 ],
			"obj-4::obj-67" : [ "live.slider", "Detail", 0 ],
			"obj-4::obj-70" : [ "Gem Mod Amount[1]", "Gem Mod Amount", 0 ],
			"obj-4::obj-9" : [ "Spacing", "Spacing", 0 ],
			"parameterbanks" : {
				"0" : {
					"index" : 0,
					"name" : "",
					"parameters" : [ "-", "-", "-", "-", "-", "-", "-", "-" ]
				}
			},
			"parameter_overrides" : {
				"obj-3::obj-15" : {
					"parameter_longname" : "xDUMMY4to"
				},
				"obj-3::obj-19" : {
					"parameter_longname" : "xDUMMY3to"
				},
				"obj-3::obj-27" : {
					"parameter_longname" : "xDUMMY8to"
				},
				"obj-3::obj-31" : {
					"parameter_longname" : "xDUMMY7to"
				},
				"obj-3::obj-37" : {
					"parameter_longname" : "live.toggle"
				},
				"obj-3::obj-38" : {
					"parameter_longname" : "xDUMMY6to"
				},
				"obj-3::obj-4" : {
					"parameter_longname" : "xDUMMY2to"
				},
				"obj-3::obj-40" : {
					"parameter_longname" : "live.toggle[7]"
				},
				"obj-3::obj-42" : {
					"parameter_longname" : "xDUMMY5to"
				},
				"obj-3::obj-53" : {
					"parameter_longname" : "xDUMMY0to"
				},
				"obj-4::obj-17" : {
					"parameter_longname" : "live.slider[29]"
				},
				"obj-4::obj-257" : {
					"parameter_longname" : "live.slider[1]"
				},
				"obj-4::obj-258" : {
					"parameter_longname" : "live.slider[7]"
				},
				"obj-4::obj-49" : {
					"parameter_longname" : "live.slider[25]"
				},
				"obj-4::obj-67" : {
					"parameter_longname" : "live.slider"
				}
			},
			"inherited_shortname" : 1
		},
		"dependency_cache" : [
			{
				"name" : "RouteValidLomId_x.maxpat",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "JSON",
				"implicit" : 1
			},
			{
				"name" : "Routing_x9.maxpat",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "JSON",
				"implicit" : 1
			},
			{
				"name" : "band1route.maxpat",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "JSON",
				"implicit" : 1
			},
			{
				"name" : "dial_small_bi_ui.js",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			},
			{
				"name" : "hslider_ui.js",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			},
			{
				"name" : "parseclick_out_ui.js",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			},
			{
				"name" : "parseclick_ui.js",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			},
			{
				"name" : "prams.maxpat",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "JSON",
				"implicit" : 1
			},
			{
				"name" : "router_h.maxpat",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "JSON",
				"implicit" : 1
			},
			{
				"name" : "router_std.maxpat",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "JSON",
				"implicit" : 1
			}
		],
		"autosave" : 0
	}
}
