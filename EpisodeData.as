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
                            { text: "How can I assist you today?", image: "" }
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
                                    { text: "Perfect!", image: "imgSmile" }
                                ],
                                damage: 0
                            },
                            {
                                label: "No, not exactly.",
                                reply: [
                                    { text: "", image: "imgAngryCat" },
                                    { text: "Once you are ready, contact customer support again.", image: "" }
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
                            { text: "BUT, you can only have ONE!", image: "" },
                            { text: "Which box would you pick?", image: "" }
                        ],
                        choices: [
                            {
                                label: "Box 1",
                                reply: [
                                    { text: "Excellent choice!", image: "" },
                                    { text: "Open the box 1 now!", image: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "Box 2",
                                reply: [
                                    { text: "Terrific choice!", image: "" },
                                    { text: "Open the box 2 now!", image: "" }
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
                    { text: "HO HO HO", image: "" },
                    { text: "", image: "imgDancingSanta" }
                ],
                questions: [
                    {
                        bubbles: [
                            { text: "What are you waiting for?", image: "" },
                            { text: "Go open all the other boxes!", image: "" }
                        ],
                        choices: [
                            {
                                label: "But one of your elf told me I can only have one.",
                                reply: [
                                    { text: "Forget what he said! I'm the boss!", image: "" },
                                    { text: "Open them all!", image: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "Will do!",
                                reply: [],
                                damage: 0
                            }
                        ]
                    }
                ],
                outro: [
                    { text: "", image: "imgSanta" }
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
                            { text: "How can I assist you today?", image: "" }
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
                            { text: "In that case, we will start a password recovery procedure.", image: "" }, 
                            { text: "I just need to check your identity.", image: "" },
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
                                    { text: "Perfect! That match your name!", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "Now I'm going to ask a few questions that you would know if you are Elizabete.", image: "" },
                            { text: "How many rocks did Santa send you?", image: "" },
                            { text: "(hint: The Rock)", image: "imgTheRock" }
                        ],
                        choices: [
                            {
                                label: "13",
                                reply: [
                                    { text: "Sorry, I guess you are not the Elizabete.", image: "" },
                                    { text: "(hint: wooden box and walnut jar)", image: "" }
                                ],
                                damage: 3 
                            },
                            {
                                label: "14",
                                reply: [
                                    { text: "Sorry, I guess you are not the Elizabete.", image: "" },
                                    { text: "(hint: wooden box and walnut jar)", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "15",
                                reply: [
                                    { text: "Sorry, I guess you are not the Elizabete.", image: "" },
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
                            { text: "Now, question about you Dog.", image: "" },
                            { text: "Which one is REAL photo of Rocky?", image: "" },
                            { text: "Rocky 1", image: "imgDogNoHat" },
                            { text: "Rocky 2", image: "imgDogSunGlasses" },
                            { text: "Rocky 3", image: "imgDogOg" },
                            { text: "Rocky 4", image: "imgDogSantaHat" }
                        ],
                        choices: [
                            {
                                label: "Rocky 1",
                                reply: [
                                    { text: "Rocky would be disappointed...", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "Rocky 2",
                                reply: [
                                    { text: "Rocky would be disappointed...", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "Rocky 3",
                                reply: [
                                    { text: "Exactly!", image: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "Rocky 4",
                                reply: [
                                    { text: "Rocky would be disappointed...", image: "" }
                                ],
                                damage: 3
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
