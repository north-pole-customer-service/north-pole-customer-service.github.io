class EpisodeData {
    private static function pickRandom(list:Array):String {
        return list[Math.floor(Math.random() * list.length)];
    }

    public static function getAll():Array {
        var npc:String = "ELF" + String(Math.floor(Math.random() * 1000)+100);
        var elfImg:String = pickRandom(["coolElf", "oldElf", "realElf", "houseElf", "scaryElf", "thorElf", "pixarElf", "evilElf"]);

        return [
            {
                npcName: npc,
                intro: [
                    { text: "Merry Christmas!", image: "" },
                    { text: "This is " + npc + " from North Pole customer support.", image: "babyElf" }
                ],
                questions: [
                    {
                        bubbles: [
                            { text: "How can I assist you on this joyful day?", image: "" }
                        ],
                        choices: [
                            {
                                label: "Hi, I got packages from the North Pole. Are all of them mine?",
                                reply: [
                                    { text: "Oh my Santa!!", image: "" },
                                    { text: "", image: "imgSurprised" },
                                    { text: "You must be the Elizabete!!", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "Did you get these three packages?", image: "imgPackages" }
                        ],
                        choices: [
                            {
                                label: "Yes, I got those three!",
                                reply: [
                                    { text: "Perfect!", image: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "No, not exactly.",
                                reply: [
                                    { text: "Hmm... Can you check again?", image: "" },
                                    { text: "Once you are ready, please contact customer support again.", image: "" }
                                ],
                                damage: 3
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "There are two boxes:", image: "" },
                            { text: "Box 1", image: "imgPackage1" },
                            { text: "Box 2", image: "imgPackage2" },
                            { text: "BUT, only ONE of them was actually made in the North Pole!", image: "" },
                            { text: "Which box would you pick?", image: "" }
                        ],
                        choices: [
                            {
                                label: "Box 1",
                                reply: [
                                    { text: "Well, it's time to find out!", image: "" },
                                    { text: "Please open the box 1 now.", image: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "Box 2",
                                reply: [
                                    { text: "Well, see it for yourself!", image: "" },
                                    { text: "Please open the box 2 now.", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    }
                ],
                outro: [
                    { text: "It was a pleasure assisting you today!", image: "" }
                ]
            },

            {
                npcName: "Santa",
                intro: [
                    { text: "HO HO HO!", image: "" },
                    { text: "Merry Christmas Elizabete!", image: "" },
                    { text: "", image: "imgSanta" }
                ],
                questions: [],
                outro: [
                    { text: "You were very naughty this year.", image: "" },
                    { text: "But no one is nice without being naughty first.", image: "" },
                    { text: "So go ahead and open the box2.", image: "" }
                ]
            },

            {
                npcName: "Santa",
                intro: [
                    { text: "HO HO HO!", image: "" },
                    { text: "Merry Christmas Elizabete!", image: "" },
                    { text: "", image: "imgSanta" }
                ],
                questions: [],
                outro: [
                    { text: "You were very nice this year.", image: "" },
                    { text: "But sometime people have to be naughty to learn and grow.", image: "" },
                    { text: "So go ahead and open the box1.", image: "" }
                ]
            },
            
            {
                npcName: npc,
                intro: [
                    { text: "Merry Christmas!", image: "" },
                    { text: "This is " + npc + " from North Pole customer support.", image: elfImg }
                ],
                questions: [
                    {
                        bubbles: [
                            { text: "How can I assist you on this joyful day?", image: "" }
                        ],
                        choices: [
                            {
                                label: "How can I open box3? I don't know the password.",
                                reply: [
                                    { text: "Ahhh I see, you forgot your password!", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "In that case, we will start a password recovery procedure.", image: "" }, { text: "I just need to check your identity.", image: "" },
                            { text: "What is your name? (hint: Korean passport)", image: "" }
                        ],
                        choices: [
                            {
                                label: "엘리자베트",
                                reply: [
                                    { text: "Elizabeth? Your majesty?", image: "queenOfEngland" },
                                    { text: "Sorry, your identity doesn't match.", image: "" }
                                ],
                                damage: 3 
                            },
                            {
                                label: "엘리자베타",
                                reply: [
                                    { text: "Elizabetta? Italian footballer?", image: "italianFootballer" },
                                    { text: "Sorry, your identity doesn't match.", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "엘리자베테",
                                reply: [
                                    { text: "Ok! That match your name!", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "Now, a few more questions to verify you are the Elizabete.", image: "" },
                            { text: "How many reindeer were needed for box3 shipping?", image: "" }
                        ],
                        choices: [
                            {
                                label: "0",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" },
                                    { text: "(hint: post stamps)", image: "" }
                                ],
                                damage: 3 
                            },
                            {
                                label: "1",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" },
                                    { text: "(hint: post stamps)", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "5",
                                reply: [
                                    { text: "Yes!!", image: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "9",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" },
                                    { text: "(hint: post stamps)", image: "" }
                                ],
                                damage: 3
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "How many rocks were shipped to you?", image: "" }
                        ],
                        choices: [
                            {
                                label: "13",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" },
                                    { text: "(hint: wooden box and walnut jar)", image: "" }
                                ],
                                damage: 3 
                            },
                            {
                                label: "14",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" },
                                    { text: "(hint: wooden box and walnut jar)", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "15",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" },
                                    { text: "(hint: wooden box and walnut jar)", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "16",
                                reply: [
                                    { text: "Spot on!", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },

                    {
                        bubbles: [
                            { text: "Which glasses do Bug wear?", image: "" },
                            { text: "Glasses 1", image: "imgGlasses1" },
                            { text: "Glasses 2", image: "imgGlasses2" },
                            { text: "Glasses 3", image: "imgGlasses3" },
                            { text: "Glasses 4", image: "imgGlasses4" }
                        ],
                        choices: [
                            {
                                label: "Glasses 1",
                                reply: [
                                    { text: "Exactly!", image: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "Glasses 2",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "Glasses 3",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "Glasses 4",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" }
                                ],
                                damage: 3
                            }
                        ]
                    },

                    {
                        bubbles: [
                            { text: "We are almost done. Thank you for your patient.", image: "" },
                            { text: "How many calls did you have with Bug this year (2026)?", image: "" }
                        ],
                        choices: [
                            {
                                label: "19",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" }
                                ],
                                damage: 3 
                            },
                            {
                                label: "21",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "23",
                                reply: [
                                    { text: "Sorry, I can't verify that you are the Elizabete.", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "25",
                                reply: [
                                    { text: "Right on the money!", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },

                    {
                        bubbles: [
                            { text: "One last question.", image: "" },
                            { text: "Why does Bug likes you?", image: "" }
                        ],
                        choices: [
                            {
                                label: "Because I am funny. You won't go without laughter after talking to me.",
                                reply: [],
                                damage: 0 
                            },
                            {
                                label: "Because I am thoughtful. I don't take people for granted.",
                                reply: [],
                                damage: 0
                            },
                            {
                                label: "Because I am brave. I have fear and people can be judgemental, but that doesn't stop me.",
                                reply: [],
                                damage: 0
                            },
                            {
                                label: "Because I am a giver. I share pastries, encouragements, and joy to people around me.",
                                reply: [],
                                damage: 0
                            }
                        ]
                    }
                ],
                outro: [
                    { text: "Certainly.", image: "" },
                    { text: "I now verify that you are indeed Elizabete.", image: "" },
                    { text: "The password for box3 is:", image: "" },
                    { text: "Your birthday (Month, day).", image: "" },
                    { text: "Unlock the box and open it by sliding lid up.", image: "imgSlidingLid" },
                    { text: "It was a pleasure assisting you today!", image: "" }
                ]
            }
        ];
    }
}
