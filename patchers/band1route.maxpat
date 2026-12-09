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
		"rect" : [ 134.0, 84.0, 1294.0, 979.0 ],
		"openinpresentation" : 1,
		"gridsize" : [ 15.0, 15.0 ],
		"boxes" : [
			{
				"box" : {
					"id" : "obj-1",
					"linecolor" : [ 0.36078431372549, 0.376470588235294, 0.411764705882353, 1.0 ],
					"maxclass" : "live.line",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 240.0, 389.0, 5.0, 100.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 216.577534, 0.0, 5.0, 152.0 ],
					"saved_attribute_attributes" : {
						"linecolor" : {
							"expression" : "themecolor.live_control_fill_handle"
						}
					}
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-50",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 899.0, 498.424192905426, 72.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 243.0, 1.21212112903595, 64.0, 19.0 ],
					"saved_attribute_attributes" : {
						"textcolor" : {
							"expression" : "themecolor.live_control_fg"
						}
					},
					"text" : "Perc Band"
				}
			},
			{
				"box" : {
					"id" : "obj-51",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 814.0, 423.424192905426, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 226.0, 3.21212112903595, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[9]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle[1]"
				}
			},
			{
				"box" : {
					"id" : "obj-52",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 813.0, 577.424192905426, 53.0, 22.0 ],
					"text" : "s bandP"
				}
			},
			{
				"box" : {
					"id" : "obj-53",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 752.0, 649.424192905426, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY10to",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 10 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub[9]"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 10 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-54",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_std.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 863.0, 647.424192905426, 114.0, 92.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 226.0, 20.21212112903595, 77.0, 41.0 ],
					"varname" : "band10",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-45",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 899.0, 129.0, 53.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 243.0, 66.08199340105057, 53.0, 19.0 ],
					"saved_attribute_attributes" : {
						"textcolor" : {
							"expression" : "themecolor.live_control_fg"
						}
					},
					"text" : "Residual"
				}
			},
			{
				"box" : {
					"id" : "obj-46",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 814.0, 54.0, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 226.0, 67.7442034482956, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[8]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle"
				}
			},
			{
				"box" : {
					"id" : "obj-47",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 813.0, 208.0, 51.0, 22.0 ],
					"text" : "s band9"
				}
			},
			{
				"box" : {
					"id" : "obj-48",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 752.0, 280.0, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY9to",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 9 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub[8]"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 9 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-49",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_std.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 863.0, 278.0, 114.0, 92.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 226.0, 84.7442034482956, 77.0, 41.0 ],
					"varname" : "band9",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-23",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 465.6666456460953, 594.5454137921333, 138.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 14.090911209583282, 133.44562590122223, 43.0, 19.0 ],
					"text" : "Band 8"
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-24",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 172.33333241939545, 614.5454124212265, 138.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 14.090911209583282, 114.65774840116501, 43.0, 19.0 ],
					"text" : "Band 7"
				}
			},
			{
				"box" : {
					"id" : "obj-25",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 381.42422717809677, 596.3635954856873, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 2.57576048374176, 134.65774703025818, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[4]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle4[1]"
				}
			},
			{
				"box" : {
					"id" : "obj-26",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 380.2121060490608, 652.1211674213409, 51.0, 22.0 ],
					"text" : "s band8"
				}
			},
			{
				"box" : {
					"id" : "obj-27",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 319.60604959726334, 724.24237459898, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY8to[1]",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 8 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub[4]"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 8 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-28",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_h.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 430.51513290405273, 722.424192905426, 151.0, 17.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 58.93939298391342, 134.0516864657402, 151.3368939757347, 17.1122989654541 ],
					"varname" : "band8",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"id" : "obj-29",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 109.90909427404404, 605.4545039534569, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 2.57576048374176, 115.86986953020096, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[5]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle3[1]"
				}
			},
			{
				"box" : {
					"id" : "obj-30",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 109.30303370952606, 652.7272279858589, 51.0, 22.0 ],
					"text" : "s band7"
				}
			},
			{
				"box" : {
					"id" : "obj-31",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 48.0909166932106, 724.8484351634979, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY7to[1]",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 7 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub[5]"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 7 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-32",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_h.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 159.0, 722.424192905426, 151.0, 17.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 58.93939298391342, 115.26380896568298, 151.3368939757347, 17.1122989654541 ],
					"varname" : "band7",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-33",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 460.8181611299515, 412.7272444367409, 138.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 14.090911209583282, 96.47593146562576, 43.0, 19.0 ],
					"text" : "Band 6"
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-34",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 165.66666620969772, 424.2423951625824, 138.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 14.090911209583282, 77.08199340105057, 43.0, 19.0 ],
					"text" : "Band 5"
				}
			},
			{
				"box" : {
					"id" : "obj-35",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 381.42422717809677, 416.9696683883667, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 2.57576048374176, 97.68805259466171, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[6]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle2[1]"
				}
			},
			{
				"box" : {
					"id" : "obj-36",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 380.2121060490608, 472.1211797595024, 51.0, 22.0 ],
					"text" : "s band6"
				}
			},
			{
				"box" : {
					"id" : "obj-38",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 319.60604959726334, 544.2423869371414, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY6to[1]",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 6 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub[6]"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 6 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-39",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_h.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 430.51513290405273, 542.4242052435875, 151.0, 17.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 58.93939298391342, 96.47593146562576, 151.3368939757347, 17.1122989654541 ],
					"varname" : "band6",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"id" : "obj-40",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 109.90909427404404, 426.6666374206543, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 2.57576048374176, 78.90017509460449, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[16]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle1[1]"
				}
			},
			{
				"box" : {
					"id" : "obj-41",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 109.30303370952606, 473.33330088853836, 51.0, 22.0 ],
					"text" : "s band5"
				}
			},
			{
				"box" : {
					"id" : "obj-42",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 48.0909166932106, 545.4545080661774, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY5to[1]",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 5 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub[7]"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 5 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-43",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_h.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 159.0, 543.6363263726234, 151.0, 17.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 58.93939298391342, 77.68805396556854, 151.3368939757347, 17.1122989654541 ],
					"varname" : "band5",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-21",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 465.4545135498047, 231.03571206331253, 138.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 14.090911209583282, 57.63190448284149, 43.0, 19.0 ],
					"text" : "Band 4"
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-22",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 172.0, 250.9090737104416, 138.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 14.090911209583282, 38.84402698278427, 43.0, 19.0 ],
					"text" : "Band 3"
				}
			},
			{
				"box" : {
					"id" : "obj-11",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 381.3214264512062, 233.03571206331253, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 2.57576048374176, 58.84402561187744, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[2]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle4"
				}
			},
			{
				"box" : {
					"id" : "obj-13",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 380.428569316864, 288.39285439252853, 51.0, 22.0 ],
					"text" : "s band4"
				}
			},
			{
				"box" : {
					"id" : "obj-15",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 319.71428418159485, 360.7142822742462, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY4to[2]",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 4 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub[2]"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 4 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-16",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_h.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 430.42856884002686, 358.92856800556183, 151.0, 17.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 58.93939298391342, 58.57575500011444, 151.3368939757347, 17.1122989654541 ],
					"varname" : "band4",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"id" : "obj-17",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 109.89285761117935, 241.96428340673447, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 2.57576048374176, 40.05614811182022, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[3]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle3"
				}
			},
			{
				"box" : {
					"id" : "obj-18",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 109.00000047683716, 289.2857115268707, 51.0, 22.0 ],
					"text" : "s band3"
				}
			},
			{
				"box" : {
					"id" : "obj-19",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 48.28571534156799, 361.6071394085884, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY3to[3]",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 3 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub[3]"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 3 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-20",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_h.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 159.0, 358.92856800556183, 151.0, 17.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 58.93939298391342, 39.78787750005722, 151.3368939757347, 17.1122989654541 ],
					"varname" : "band3",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-10",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 460.6060290336609, 49.321429789066315, 138.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 13.939392983913422, 20.606059193611145, 43.0, 19.0 ],
					"text" : "Band 2"
				}
			},
			{
				"box" : {
					"fontsize" : 11.0,
					"id" : "obj-9",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 165.5, 61.0, 138.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 13.939392983913422, 1.21212112903595, 43.0, 19.0 ],
					"text" : "Band 1"
				}
			},
			{
				"box" : {
					"id" : "obj-2",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 381.24999636411667, 53.321429789066315, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 2.424242258071899, 21.818180322647095, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[1]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle2"
				}
			},
			{
				"box" : {
					"id" : "obj-3",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 380.3571392297745, 108.67857211828232, 51.0, 22.0 ],
					"text" : "s band2"
				}
			},
			{
				"box" : {
					"id" : "obj-4",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 319.6428540945053, 181.0, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY2to[3]",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 2 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub[1]"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 2 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-5",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_h.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 430.3571387529373, 179.2142857313156, 151.0, 17.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 58.93939298391342, 20.94384914636612, 151.3368939757347, 17.1122989654541 ],
					"varname" : "band2",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"id" : "obj-37",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 110.0, 63.0, 15.0, 15.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 2.424242258071899, 3.030302822589874, 15.0, 15.0 ],
					"rounded" : 3.0,
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.toggle[17]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.toggle",
							"parameter_type" : 2
						}
					},
					"varname" : "live.toggle1"
				}
			},
			{
				"box" : {
					"id" : "obj-12",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 109.0, 110.0, 51.0, 22.0 ],
					"text" : "s band1"
				}
			},
			{
				"box" : {
					"id" : "obj-104",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 48.0, 182.0, 100.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_enum" : [ "No Output", "CV 1L", "CV 1R", "CV 2L", "CV 2R", "ADAT 1", "ADAT 2", "ADAT 3", "ADAT 4", "ADAT 5", "ADAT 6", "ADAT 7", "ADAT 8" ],
							"parameter_initial" : [ 0 ],
							"parameter_longname" : "xDUMMY1to",
							"parameter_mmax" : 12,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "Band 1 To",
							"parameter_type" : 2
						}
					},
					"varname" : "sub"
				}
			},
			{
				"box" : {
					"args" : [ "audio_outputs", 1 ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-14",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "router_h.maxpat",
					"numinlets" : 2,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 159.0, 180.0, 151.0, 17.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 58.93939298391342, 2.155971646308899, 151.3368939757347, 17.1122989654541 ],
					"varname" : "band1",
					"viewvisibility" : 1
				}
			},
			{
				"box" : {
					"id" : "obj-55",
					"maxclass" : "live.toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"rounded" : 3.0,
					"presentation" : 1,
					"presentation_rect" : [ 226.0, 132.27628576755524, 15.0, 15.0 ],
					"patching_rect" : [ 814.0, 470.0, 15.0, 15.0 ],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_longname" : "Dry",
							"parameter_shortname" : "Dry",
							"parameter_type" : 2,
							"parameter_enum" : [ "off", "on" ],
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>"
						}
					},
					"varname" : "Dry"
				}
			},
			{
				"box" : {
					"id" : "obj-56",
					"maxclass" : "comment",
					"text" : "Dry",
					"numinlets" : 1,
					"numoutlets" : 0,
					"outlettype" : [],
					"presentation" : 1,
					"presentation_rect" : [ 243.0, 130.6140757203102, 64.0, 19.0 ],
					"patching_rect" : [ 843.0, 468.0, 64.0, 19.0 ]
				}
			},
			{
				"box" : {
					"id" : "obj-57",
					"maxclass" : "newobj",
					"text" : "s dry_gain",
					"numinlets" : 1,
					"numoutlets" : 0,
					"outlettype" : [],
					"patching_rect" : [ 846.0, 470.0, 66.0, 22.0 ]
				}
			}
		],
		"lines" : [
			{
				"patchline" : {
					"destination" : [ "obj-14", 0 ],
					"source" : [ "obj-104", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-13", 0 ],
					"order" : 0,
					"source" : [ "obj-11", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-16", 1 ],
					"order" : 1,
					"source" : [ "obj-11", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-104", 0 ],
					"source" : [ "obj-14", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-16", 0 ],
					"source" : [ "obj-15", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-15", 0 ],
					"source" : [ "obj-16", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-18", 0 ],
					"order" : 1,
					"source" : [ "obj-17", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-20", 1 ],
					"order" : 0,
					"source" : [ "obj-17", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-20", 0 ],
					"source" : [ "obj-19", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-3", 0 ],
					"order" : 0,
					"source" : [ "obj-2", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-5", 1 ],
					"order" : 1,
					"source" : [ "obj-2", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-19", 0 ],
					"source" : [ "obj-20", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-26", 0 ],
					"order" : 0,
					"source" : [ "obj-25", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-28", 1 ],
					"order" : 1,
					"source" : [ "obj-25", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-28", 0 ],
					"source" : [ "obj-27", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-27", 0 ],
					"source" : [ "obj-28", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-30", 0 ],
					"order" : 1,
					"source" : [ "obj-29", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-32", 1 ],
					"order" : 0,
					"source" : [ "obj-29", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-32", 0 ],
					"source" : [ "obj-31", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-31", 0 ],
					"source" : [ "obj-32", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-36", 0 ],
					"order" : 0,
					"source" : [ "obj-35", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-39", 1 ],
					"order" : 1,
					"source" : [ "obj-35", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-12", 0 ],
					"order" : 1,
					"source" : [ "obj-37", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-14", 1 ],
					"order" : 0,
					"source" : [ "obj-37", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-39", 0 ],
					"source" : [ "obj-38", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-38", 0 ],
					"source" : [ "obj-39", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-5", 0 ],
					"source" : [ "obj-4", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-41", 0 ],
					"order" : 1,
					"source" : [ "obj-40", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-43", 1 ],
					"order" : 0,
					"source" : [ "obj-40", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-43", 0 ],
					"source" : [ "obj-42", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-42", 0 ],
					"source" : [ "obj-43", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-47", 0 ],
					"order" : 0,
					"source" : [ "obj-46", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-49", 1 ],
					"order" : 1,
					"source" : [ "obj-46", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-49", 0 ],
					"source" : [ "obj-48", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-48", 0 ],
					"source" : [ "obj-49", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-4", 0 ],
					"source" : [ "obj-5", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-52", 0 ],
					"order" : 0,
					"source" : [ "obj-51", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-54", 1 ],
					"order" : 1,
					"source" : [ "obj-51", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-54", 0 ],
					"source" : [ "obj-53", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-53", 0 ],
					"source" : [ "obj-54", 0 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "obj-55", 0 ],
					"destination" : [ "obj-57", 0 ]
				}
			}
		],
		"originid" : "pat-418",
		"parameters" : {
			"obj-104" : [ "xDUMMY1to", "Band 1 To", 0 ],
			"obj-11" : [ "live.toggle[2]", "live.toggle", 0 ],
			"obj-15" : [ "xDUMMY4to[2]", "Band 4 To", 0 ],
			"obj-17" : [ "live.toggle[3]", "live.toggle", 0 ],
			"obj-19" : [ "xDUMMY3to[3]", "Band 3 To", 0 ],
			"obj-2" : [ "live.toggle[1]", "live.toggle", 0 ],
			"obj-25" : [ "live.toggle[4]", "live.toggle", 0 ],
			"obj-27" : [ "xDUMMY8to[1]", "Band 8 To", 0 ],
			"obj-29" : [ "live.toggle[5]", "live.toggle", 0 ],
			"obj-31" : [ "xDUMMY7to[1]", "Band 7 To", 0 ],
			"obj-35" : [ "live.toggle[6]", "live.toggle", 0 ],
			"obj-37" : [ "live.toggle[17]", "live.toggle", 0 ],
			"obj-38" : [ "xDUMMY6to[1]", "Band 6 To", 0 ],
			"obj-4" : [ "xDUMMY2to[3]", "Band 2 To", 0 ],
			"obj-40" : [ "live.toggle[16]", "live.toggle", 0 ],
			"obj-42" : [ "xDUMMY5to[1]", "Band 5 To", 0 ],
			"obj-46" : [ "live.toggle[8]", "live.toggle", 0 ],
			"obj-48" : [ "xDUMMY9to", "Band 9 To", 0 ],
			"obj-51" : [ "live.toggle[9]", "live.toggle", 0 ],
			"obj-53" : [ "xDUMMY10to", "Band 10 To", 0 ],
			"parameterbanks" : {
				"0" : {
					"index" : 0,
					"name" : "",
					"parameters" : [ "-", "-", "-", "-", "-", "-", "-", "-" ]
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
			},
			{
				"name" : "routing_x9.maxpat",
				"bootpath" : ".",
				"patcherrelativepath" : ".",
				"type" : "JSON",
				"implicit" : 1
			}
		],
		"autosave" : 0
	}
}
