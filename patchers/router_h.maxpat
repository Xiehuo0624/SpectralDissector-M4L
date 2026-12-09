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
		"rect" : [ 234.0, 100.0, 1224.0, 848.0 ],
		"openinpresentation" : 1,
		"default_fontsize" : 10.0,
		"default_fontface" : 1,
		"gridsize" : [ 15.0, 15.0 ],
		"boxes" : [
			{
				"box" : {
					"comment" : "",
					"id" : "obj-37",
					"index" : 0,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 555.0, 244.5, 30.0, 30.0 ]
				}
			},
			{
				"box" : {
					"id" : "obj-23",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 442.0, 299.5, 29.5, 20.0 ],
					"text" : "i"
				}
			},
			{
				"box" : {
					"id" : "obj-27",
					"linecount" : 2,
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 3,
					"outlettype" : [ "bang", "bang", "" ],
					"patching_rect" : [ 442.0, 336.5, 38.0, 31.0 ],
					"presentation_linecount" : 2,
					"text" : "sel 1 0"
				}
			},
			{
				"box" : {
					"id" : "obj-32",
					"linecount" : 2,
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 442.0, 512.5, 91.0, 31.0 ],
					"presentation_linecount" : 2,
					"text" : "prepend textcolor"
				}
			},
			{
				"box" : {
					"id" : "obj-17",
					"linecount" : 2,
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "" ],
					"patching_rect" : [ 460.0, 469.5, 247.0, 31.0 ],
					"presentation_linecount" : 2,
					"text" : "route \"LCD Text / Icon\" \"LCD Text / Icon (Inactive)\""
				}
			},
			{
				"box" : {
					"id" : "obj-33",
					"linecount" : 2,
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 541.0, 384.5, 135.0, 31.0 ],
					"presentation_linecount" : 2,
					"text" : "\"LCD Text / Icon (Inactive)\""
				}
			},
			{
				"box" : {
					"id" : "obj-34",
					"linecount" : 2,
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 442.0, 384.5, 88.0, 31.0 ],
					"presentation_linecount" : 2,
					"text" : "\"LCD Text / Icon\""
				}
			},
			{
				"box" : {
					"id" : "obj-35",
					"linecount" : 2,
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"patching_rect" : [ 442.0, 426.5, 56.0, 31.0 ],
					"presentation_linecount" : 2,
					"text" : "live.colors"
				}
			},
			{
				"box" : {
					"id" : "obj-6",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "bang", "int", "int" ],
					"patching_rect" : [ 390.0, 244.5, 123.0, 20.0 ],
					"text" : "live.thisdevice"
				}
			},
			{
				"box" : {
					"id" : "obj-19",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 266.0, 81.0, 29.5, 20.0 ],
					"text" : "0"
				}
			},
			{
				"box" : {
					"comment" : "",
					"id" : "obj-10",
					"index" : 0,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 140.0, 162.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : {
					"comment" : "",
					"id" : "obj-8",
					"index" : 0,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 105.5, 162.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : {
					"id" : "obj-75",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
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
						"rect" : [ 84.0, 144.0, 640.0, 480.0 ],
						"default_fontsize" : 10.0,
						"default_fontface" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"boxes" : [
							{
								"box" : {
									"id" : "obj-38",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 2,
									"outlettype" : [ "", "" ],
									"patching_rect" : [ 50.0, 258.0, 37.0, 20.0 ],
									"text" : "zl rev"
								}
							},
							{
								"box" : {
									"id" : "obj-35",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 50.0, 207.0, 29.5, 20.0 ],
									"text" : "join"
								}
							},
							{
								"box" : {
									"id" : "obj-34",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "bang" ],
									"patching_rect" : [ 50.0, 144.0, 29.5, 20.0 ],
									"text" : "t l b"
								}
							},
							{
								"box" : {
									"id" : "obj-33",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "clear", "bang" ],
									"patching_rect" : [ 185.0, 144.0, 55.0, 20.0 ],
									"text" : "t clear b"
								}
							},
							{
								"box" : {
									"id" : "obj-32",
									"maxclass" : "newobj",
									"numinlets" : 5,
									"numoutlets" : 4,
									"outlettype" : [ "int", "", "", "int" ],
									"patching_rect" : [ 200.0, 179.0, 61.0, 20.0 ],
									"text" : "counter"
								}
							},
							{
								"box" : {
									"id" : "obj-27",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 4,
									"outlettype" : [ "", "", "", "" ],
									"patching_rect" : [ 50.0, 296.0, 115.0, 20.0 ],
									"saved_object_attributes" : {
										"embed" : 0,
										"precision" : 6
									},
									"text" : "coll ---current_index"
								}
							},
							{
								"box" : {
									"id" : "obj-17",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "" ],
									"patching_rect" : [ 107.0, 100.0, 109.0, 20.0 ],
									"text" : "route append clear"
								}
							},
							{
								"box" : {
									"comment" : "",
									"id" : "obj-74",
									"index" : 1,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 107.0, 40.0, 30.0, 30.0 ]
								}
							}
						],
						"lines" : [
							{
								"patchline" : {
									"destination" : [ "obj-33", 0 ],
									"source" : [ "obj-17", 1 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-34", 0 ],
									"source" : [ "obj-17", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-35", 1 ],
									"source" : [ "obj-32", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-27", 0 ],
									"midpoints" : [ 194.5, 290.0, 59.5, 290.0 ],
									"source" : [ "obj-33", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-32", 2 ],
									"source" : [ "obj-33", 1 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-32", 0 ],
									"source" : [ "obj-34", 1 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-35", 0 ],
									"source" : [ "obj-34", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-38", 0 ],
									"source" : [ "obj-35", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-27", 0 ],
									"source" : [ "obj-38", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-17", 0 ],
									"source" : [ "obj-74", 0 ]
								}
							}
						],
						"originid" : "pat-206",
						"bgcolor" : [ 0.56078431372549, 0.56078431372549, 0.56078431372549, 1.0 ],
						"editing_bgcolor" : [ 0.56078431372549, 0.56078431372549, 0.56078431372549, 1.0 ]
					},
					"patching_rect" : [ 290.5, 731.5, 84.0, 20.0 ],
					"saved_object_attributes" : {
						"editing_bgcolor" : [ 0.56078431372549, 0.56078431372549, 0.56078431372549, 1.0 ],
						"fontface" : 1,
						"fontsize" : 10.0,
						"globalpatchername" : "",
						"locked_bgcolor" : [ 0.56078431372549, 0.56078431372549, 0.56078431372549, 1.0 ]
					},
					"text" : "p local_ch_map"
				}
			},
			{
				"box" : {
					"id" : "obj-13",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 266.0, 18.0, 45.0, 20.0 ],
					"text" : "r ---else"
				}
			},
			{
				"box" : {
					"id" : "obj-42",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 94.5, 213.0, 29.75, 20.0 ],
					"text" : "gate"
				}
			},
			{
				"box" : {
					"id" : "obj-41",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 206.0, 81.0, 29.5, 20.0 ],
					"text" : "1"
				}
			},
			{
				"box" : {
					"id" : "obj-38",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 206.0, 18.0, 48.0, 20.0 ],
					"text" : "r ---linux"
				}
			},
			{
				"box" : {
					"id" : "obj-36",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 105.5, 128.0, 29.5, 20.0 ],
					"text" : "gate"
				}
			},
			{
				"box" : {
					"id" : "obj-18",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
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
						"rect" : [ 84.0, 144.0, 640.0, 480.0 ],
						"default_fontsize" : 10.0,
						"default_fontface" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"boxes" : [
							{
								"box" : {
									"id" : "obj-4",
									"linecount" : 5,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 172.0, 122.0, 150.0, 62.0 ],
									"text" : "As of now, Coll's editor does not display symbol-integers in their intended form(in Quotes); nevertheless, the output remains accurate."
								}
							},
							{
								"box" : {
									"id" : "obj-64",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 50.0, 310.0, 72.0, 20.0 ],
									"text" : "prepend set"
								}
							},
							{
								"box" : {
									"id" : "obj-63",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "int", "int" ],
									"patching_rect" : [ 51.0, 237.0, 29.5, 20.0 ],
									"text" : "t 0 i"
								}
							},
							{
								"box" : {
									"id" : "obj-62",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 51.0, 267.0, 52.0, 20.0 ],
									"text" : "gate 1 1"
								}
							},
							{
								"box" : {
									"id" : "obj-59",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 51.0, 178.0, 71.0, 20.0 ],
									"text" : "fromsymbol"
								}
							},
							{
								"box" : {
									"coll_data" : {
										"count" : 13,
										"data" : [
											{
												"key" : 5,
												"value" : [ 1 ]
											},
											{
												"key" : 6,
												"value" : [ 2 ]
											},
											{
												"key" : 7,
												"value" : [ 3 ]
											},
											{
												"key" : 8,
												"value" : [ 4 ]
											},
											{
												"key" : 9,
												"value" : [ 5 ]
											},
											{
												"key" : 10,
												"value" : [ 6 ]
											},
											{
												"key" : 11,
												"value" : [ 7 ]
											},
											{
												"key" : 12,
												"value" : [ 8 ]
											},
											{
												"key" : 13,
												"value" : [ 9 ]
											},
											{
												"key" : 14,
												"value" : [ 10 ]
											},
											{
												"key" : 15,
												"value" : [ 11 ]
											},
											{
												"key" : 16,
												"value" : [ 12 ]
											},
											{
												"key" : "No Output",
												"value" : [ 0 ]
											}
										]
									},
									"id" : "obj-58",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 4,
									"outlettype" : [ "", "", "", "" ],
									"patching_rect" : [ 51.0, 206.0, 104.0, 20.0 ],
									"saved_object_attributes" : {
										"embed" : 1,
										"precision" : 6
									},
									"text" : "coll ---translate_in"
								}
							},
							{
								"box" : {
									"id" : "obj-54",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 2,
									"outlettype" : [ "", "" ],
									"patching_rect" : [ 51.0, 152.0, 77.0, 20.0 ],
									"text" : "route symbol"
								}
							},
							{
								"box" : {
									"id" : "obj-41",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 2,
									"outlettype" : [ "", "" ],
									"patching_rect" : [ 51.0, 100.0, 93.0, 20.0 ],
									"text" : "route checkitem"
								}
							},
							{
								"box" : {
									"id" : "obj-39",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 4,
									"outlettype" : [ "", "", "", "" ],
									"patching_rect" : [ 51.0, 122.0, 115.0, 20.0 ],
									"saved_object_attributes" : {
										"embed" : 0,
										"precision" : 6
									},
									"text" : "coll ---current_index"
								}
							},
							{
								"box" : {
									"comment" : "",
									"id" : "obj-13",
									"index" : 1,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 51.0, 40.0, 30.0, 30.0 ]
								}
							},
							{
								"box" : {
									"comment" : "",
									"id" : "obj-17",
									"index" : 1,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 50.0, 390.0, 30.0, 30.0 ]
								}
							}
						],
						"lines" : [
							{
								"patchline" : {
									"destination" : [ "obj-41", 0 ],
									"source" : [ "obj-13", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-54", 0 ],
									"source" : [ "obj-39", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-39", 0 ],
									"source" : [ "obj-41", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-59", 0 ],
									"source" : [ "obj-54", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-63", 0 ],
									"source" : [ "obj-58", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-58", 0 ],
									"source" : [ "obj-59", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-64", 0 ],
									"source" : [ "obj-62", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-62", 1 ],
									"source" : [ "obj-63", 1 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-62", 0 ],
									"source" : [ "obj-63", 0 ]
								}
							},
							{
								"patchline" : {
									"destination" : [ "obj-17", 0 ],
									"source" : [ "obj-64", 0 ]
								}
							}
						],
						"originid" : "pat-210",
						"bgcolor" : [ 0.56078431372549, 0.56078431372549, 0.56078431372549, 1.0 ],
						"editing_bgcolor" : [ 0.56078431372549, 0.56078431372549, 0.56078431372549, 1.0 ]
					},
					"patching_rect" : [ 431.0, 81.0, 70.0, 20.0 ],
					"saved_object_attributes" : {
						"editing_bgcolor" : [ 0.56078431372549, 0.56078431372549, 0.56078431372549, 1.0 ],
						"fontface" : 1,
						"fontsize" : 10.0,
						"globalpatchername" : "",
						"locked_bgcolor" : [ 0.56078431372549, 0.56078431372549, 0.56078431372549, 1.0 ]
					},
					"text" : "p set on load"
				}
			},
			{
				"box" : {
					"id" : "obj-72",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 156.0, 823.0, 66.0, 20.0 ],
					"text" : "fromsymbol"
				}
			},
			{
				"box" : {
					"id" : "obj-22",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "int", "int" ],
					"patching_rect" : [ 174.0, 509.0, 29.5, 20.0 ],
					"text" : "t 1 0"
				}
			},
			{
				"box" : {
					"id" : "obj-14",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 174.0, 543.0, 29.5, 20.0 ],
					"text" : "gate"
				}
			},
			{
				"box" : {
					"id" : "obj-12",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 116.0, 81.0, 46.0, 20.0 ],
					"text" : "gate 1 1"
				}
			},
			{
				"box" : {
					"id" : "obj-2",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "int", "int" ],
					"patching_rect" : [ 94.5, 235.0, 40.0, 20.0 ],
					"text" : "t 1 i 0"
				}
			},
			{
				"box" : {
					"id" : "obj-31",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 136.5, 314.0, 29.5, 20.0 ],
					"text" : "!= 0"
				}
			},
			{
				"box" : {
					"id" : "obj-30",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 136.5, 345.0, 29.5, 20.0 ],
					"text" : "gate"
				}
			},
			{
				"box" : {
					"id" : "obj-26",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "int", "int" ],
					"patching_rect" : [ 105.0, 282.0, 29.5, 20.0 ],
					"text" : "t i i"
				}
			},
			{
				"box" : {
					"id" : "obj-25",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 105.0, 373.0, 29.5, 20.0 ],
					"text" : "i"
				}
			},
			{
				"box" : {
					"id" : "obj-24",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "bang", "" ],
					"patching_rect" : [ 174.0, 662.0, 84.0, 20.0 ],
					"text" : "sel \"No Output\""
				}
			},
			{
				"box" : {
					"id" : "obj-99",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 156.25, 880.0, 65.0, 20.0 ],
					"text" : "prepend set"
				}
			},
			{
				"box" : {
					"id" : "obj-95",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 59.0, 509.0, 71.0, 20.0 ],
					"text" : "route symbol"
				}
			},
			{
				"box" : {
					"coll_data" : {
						"count" : 13,
						"data" : [
							{
								"key" : 5,
								"value" : [ 1 ]
							},
							{
								"key" : 6,
								"value" : [ 2 ]
							},
							{
								"key" : 7,
								"value" : [ 3 ]
							},
							{
								"key" : 8,
								"value" : [ 4 ]
							},
							{
								"key" : 9,
								"value" : [ 5 ]
							},
							{
								"key" : 10,
								"value" : [ 6 ]
							},
							{
								"key" : 11,
								"value" : [ 7 ]
							},
							{
								"key" : 12,
								"value" : [ 8 ]
							},
							{
								"key" : 13,
								"value" : [ 9 ]
							},
							{
								"key" : 14,
								"value" : [ 10 ]
							},
							{
								"key" : 15,
								"value" : [ 11 ]
							},
							{
								"key" : 16,
								"value" : [ 12 ]
							},
							{
								"key" : "No Output",
								"value" : [ 0 ]
							}
						]
					},
					"id" : "obj-69",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "", "" ],
					"patching_rect" : [ 156.25, 854.0, 95.0, 20.0 ],
					"saved_object_attributes" : {
						"embed" : 1,
						"precision" : 6
					},
					"text" : "coll ---translate_in"
				}
			},
			{
				"box" : {
					"id" : "obj-29",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 59.0, 543.0, 86.0, 20.0 ],
					"text" : "prepend symbol"
				}
			},
			{
				"box" : {
					"coll_data" : {
						"count" : 13,
						"data" : [
							{
								"key" : 0,
								"value" : [ "No Output" ]
							},
							{
								"key" : 1,
								"value" : [ 5 ]
							},
							{
								"key" : 2,
								"value" : [ 6 ]
							},
							{
								"key" : 3,
								"value" : [ 7 ]
							},
							{
								"key" : 4,
								"value" : [ 8 ]
							},
							{
								"key" : 5,
								"value" : [ 9 ]
							},
							{
								"key" : 6,
								"value" : [ 10 ]
							},
							{
								"key" : 7,
								"value" : [ 11 ]
							},
							{
								"key" : 8,
								"value" : [ 12 ]
							},
							{
								"key" : 9,
								"value" : [ 13 ]
							},
							{
								"key" : 10,
								"value" : [ 14 ]
							},
							{
								"key" : 11,
								"value" : [ 15 ]
							},
							{
								"key" : 12,
								"value" : [ 16 ]
							}
						]
					},
					"id" : "obj-11",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "", "" ],
					"patching_rect" : [ 59.0, 475.0, 101.0, 20.0 ],
					"saved_object_attributes" : {
						"embed" : 1,
						"precision" : 6
					},
					"text" : "coll ---translate_out"
				}
			},
			{
				"box" : {
					"id" : "obj-7",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 174.0, 475.0, 21.0, 20.0 ],
					"text" : "t b"
				}
			},
			{
				"box" : {
					"id" : "obj-15",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "int", "int" ],
					"patching_rect" : [ 105.0, 398.0, 29.5, 20.0 ],
					"text" : "t i i"
				}
			},
			{
				"box" : {
					"id" : "obj-9",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 273.5, 398.0, 40.0, 20.0 ],
					"text" : "r ---init"
				}
			},
			{
				"box" : {
					"id" : "obj-49",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "" ],
					"patching_rect" : [ 269.5, 662.0, 40.0, 20.0 ],
					"text" : "t l l l"
				}
			},
			{
				"box" : {
					"allowdrag" : 0,
					"annotation" : "Selects an insertion point in the selected track.",
					"bgcolor" : [ 0.070588235294118, 0.07843137254902, 0.090196078431373, 1.0 ],
					"bgfillcolor_angle" : 270.0,
					"bgfillcolor_autogradient" : 0,
					"bgfillcolor_color" : [ 0.070588235294118, 0.07843137254902, 0.090196078431373, 1.0 ],
					"bgfillcolor_color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
					"bgfillcolor_color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
					"bgfillcolor_proportion" : 0.39,
					"bgfillcolor_type" : "color",
					"blanksym" : "",
					"fontname" : "Ableton Sans Medium Regular",
					"hint" : "",
					"id" : "obj-3",
					"items" : "<none>",
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 402.0, 731.5, 80.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 75.0, -2.0, 76.0, 20.0 ],
					"saved_attribute_attributes" : {
						"bgfillcolor" : {
							"expression" : "themecolor.live_lcd_bg"
						}
					},
					"textcolor" : [ 1.0, 0.568627450980392, 0.764705882352941, 1.0 ],
					"varname" : "Insertion Point Selector"
				}
			},
			{
				"box" : {
					"allowdrag" : 0,
					"annotation" : "Selects a target track.",
					"bgcolor" : [ 0.070588235294118, 0.07843137254902, 0.090196078431373, 1.0 ],
					"bgfillcolor_angle" : 270.0,
					"bgfillcolor_autogradient" : 0,
					"bgfillcolor_color" : [ 0.070588235294118, 0.07843137254902, 0.090196078431373, 1.0 ],
					"bgfillcolor_color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
					"bgfillcolor_color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
					"bgfillcolor_proportion" : 0.39,
					"bgfillcolor_type" : "color",
					"color" : [ 0.992157, 0.745098, 0.05098, 1.0 ],
					"fontname" : "Ableton Sans Medium Regular",
					"hint" : "",
					"id" : "obj-4",
					"items" : [ "Ext. Out", ",", "3-Audio", ",", "4-Audio", ",", "A-Reverb", ",", "B-Delay", ",", "No Output" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 402.0, 634.0, 80.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 0.0, -2.0, 76.0, 20.0 ],
					"saved_attribute_attributes" : {
						"bgfillcolor" : {
							"expression" : "themecolor.live_lcd_bg"
						}
					},
					"textcolor" : [ 1.0, 0.568627450980392, 0.764705882352941, 1.0 ],
					"varname" : "Target Track Selector"
				}
			},
			{
				"box" : {
					"id" : "obj-28",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 273.5, 432.0, 132.0, 20.0 ],
					"text" : "#1 #2"
				}
			},
			{
				"box" : {
					"color" : [ 0.426674067974091, 0.426674067974091, 0.426674067974091, 1.0 ],
					"id" : "obj-97",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 3,
					"outlettype" : [ "clear", "clear", "" ],
					"patching_rect" : [ 174.0, 605.5, 206.0, 20.0 ],
					"text" : "routing_x9"
				}
			}
		],
		"lines" : [
			{
				"patchline" : {
					"destination" : [ "obj-42", 1 ],
					"source" : [ "obj-10", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-95", 0 ],
					"source" : [ "obj-11", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-36", 1 ],
					"source" : [ "obj-12", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-19", 0 ],
					"source" : [ "obj-13", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-97", 0 ],
					"source" : [ "obj-14", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-11", 0 ],
					"midpoints" : [ 114.5, 453.0, 68.5, 453.0 ],
					"source" : [ "obj-15", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-7", 0 ],
					"midpoints" : [ 125.0, 442.5, 183.5, 442.5 ],
					"source" : [ "obj-15", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-32", 0 ],
					"midpoints" : [ 583.5, 511.0, 451.5, 511.0 ],
					"source" : [ "obj-17", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-32", 0 ],
					"source" : [ "obj-17", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-36", 1 ],
					"midpoints" : [ 440.5, 114.0, 125.5, 114.0 ],
					"source" : [ "obj-18", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-36", 0 ],
					"order" : 0,
					"source" : [ "obj-19", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-42", 0 ],
					"midpoints" : [ 275.5, 207.0, 104.0, 207.0 ],
					"order" : 1,
					"source" : [ "obj-19", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-12", 0 ],
					"midpoints" : [ 125.0, 269.0, 81.0, 269.0, 81.0, 19.0, 125.5, 19.0 ],
					"source" : [ "obj-2", 2 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-12", 0 ],
					"midpoints" : [ 104.0, 269.0, 81.0, 269.0, 81.0, 18.0, 125.5, 18.0 ],
					"source" : [ "obj-2", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-26", 0 ],
					"source" : [ "obj-2", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-14", 1 ],
					"source" : [ "obj-22", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-14", 0 ],
					"source" : [ "obj-22", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-27", 0 ],
					"source" : [ "obj-23", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-30", 1 ],
					"midpoints" : [ 183.5, 718.0, 39.0, 718.0, 39.0, 339.0, 156.5, 339.0 ],
					"source" : [ "obj-24", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-15", 0 ],
					"source" : [ "obj-25", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-25", 0 ],
					"source" : [ "obj-26", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-31", 0 ],
					"source" : [ "obj-26", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-33", 0 ],
					"midpoints" : [ 461.0, 377.5, 550.5, 377.5 ],
					"source" : [ "obj-27", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-34", 0 ],
					"source" : [ "obj-27", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-97", 2 ],
					"midpoints" : [ 283.0, 563.5, 370.5, 563.5 ],
					"source" : [ "obj-28", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-3", 0 ],
					"midpoints" : [ 68.5, 705.0, 411.5, 705.0 ],
					"source" : [ "obj-29", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-72", 0 ],
					"midpoints" : [ 442.0, 786.75, 165.5, 786.75 ],
					"source" : [ "obj-3", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-97", 1 ],
					"midpoints" : [ 411.5, 926.5, 116.0, 926.5, 116.0, 589.0, 277.0, 589.0 ],
					"source" : [ "obj-3", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-25", 0 ],
					"source" : [ "obj-30", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-30", 0 ],
					"source" : [ "obj-31", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-3", 0 ],
					"midpoints" : [ 451.5, 621.0, 399.0, 621.0, 399.0, 717.0, 411.5, 717.0 ],
					"order" : 0,
					"source" : [ "obj-32", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-4", 0 ],
					"midpoints" : [ 451.5, 621.0, 411.5, 621.0 ],
					"order" : 1,
					"source" : [ "obj-32", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-35", 0 ],
					"midpoints" : [ 550.5, 415.0, 451.5, 415.0 ],
					"source" : [ "obj-33", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-35", 0 ],
					"source" : [ "obj-34", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-17", 0 ],
					"source" : [ "obj-35", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-23", 0 ],
					"midpoints" : [ 488.5, 456.5, 686.0, 456.5, 686.0, 288.5, 451.5, 288.5 ],
					"source" : [ "obj-35", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-8", 0 ],
					"source" : [ "obj-36", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-27", 0 ],
					"source" : [ "obj-37", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-41", 0 ],
					"source" : [ "obj-38", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-97", 0 ],
					"midpoints" : [ 411.5, 691.0, 542.0, 691.0, 542.0, 577.0, 183.5, 577.0 ],
					"source" : [ "obj-4", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-36", 0 ],
					"midpoints" : [ 215.5, 116.0, 115.0, 116.0 ],
					"order" : 0,
					"source" : [ "obj-41", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-42", 0 ],
					"midpoints" : [ 215.5, 116.0, 90.25, 116.0, 90.25, 188.0, 104.0, 188.0 ],
					"order" : 1,
					"source" : [ "obj-41", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-2", 0 ],
					"source" : [ "obj-42", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-18", 0 ],
					"midpoints" : [ 279.0, 692.0, 766.75, 692.0, 766.75, 11.0, 440.5, 11.0 ],
					"source" : [ "obj-49", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-3", 0 ],
					"midpoints" : [ 289.5, 719.75, 411.5, 719.75 ],
					"source" : [ "obj-49", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-75", 0 ],
					"source" : [ "obj-49", 2 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-23", 0 ],
					"source" : [ "obj-6", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-34", 0 ],
					"midpoints" : [ 399.5, 373.0, 451.5, 373.0 ],
					"source" : [ "obj-6", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-99", 0 ],
					"source" : [ "obj-69", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-22", 0 ],
					"source" : [ "obj-7", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-69", 0 ],
					"source" : [ "obj-72", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-28", 0 ],
					"source" : [ "obj-9", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-29", 0 ],
					"source" : [ "obj-95", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-29", 0 ],
					"source" : [ "obj-95", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-24", 0 ],
					"midpoints" : [ 370.5, 647.0, 183.5, 647.0 ],
					"source" : [ "obj-97", 2 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-4", 0 ],
					"midpoints" : [ 183.5, 648.0, 390.0, 648.0, 390.0, 608.0, 411.5, 608.0 ],
					"source" : [ "obj-97", 0 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-49", 0 ],
					"midpoints" : [ 277.0, 632.5, 279.0, 632.5 ],
					"source" : [ "obj-97", 1 ]
				}
			},
			{
				"patchline" : {
					"destination" : [ "obj-12", 1 ],
					"midpoints" : [ 165.75, 925.0, 40.25, 925.0, 40.25, 5.0, 152.5, 5.0 ],
					"source" : [ "obj-99", 0 ]
				}
			}
		],
		"originid" : "pat-204",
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
			}
		],
		"autosave" : 0
	}
}
