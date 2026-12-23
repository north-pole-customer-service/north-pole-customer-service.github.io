class EpisodeData {
    private static function pickRandom(list:Array):String {
        return list[Math.floor(Math.random() * list.length)];
    }

    public static function getAll():Array {
        var npc:String = "ELF" + String(Math.floor(Math.random() * 1000) + 100);
        var elfImg:String = pickRandom(["coolElf", "oldElf", "realElf", "houseElf", "scaryElf", "thorElf", "pixarElf", "evilElf"]);

        return [
            {
                npcName: npc,
                intro: [
                    { text: "Merry Christmas!", image: "", sound: "" },
                    { text: "This is " + npc + " from North Pole customer support.", image: "babyElf", sound: "" }
                ],
                questions: [
                    {
                        bubbles: [
                            { text: "How can I assist you today?", image: "", sound: "" }
                        ],
                        choices: [
                            {
                                label: "Hi, I got packages from the North Pole. Are all of them mine?",
                                reply: [
                                    { text: "Oh my Santa!!", image: "", sound: "" },
                                    { text: "", image: "imgSurprised", sound: "" },
                                    { text: "You must be the Elizabete!!", image: "", sound: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "Did you get these three packages?", image: "imgPackages", sound: "" }
                        ],
                        choices: [
                            {
                                label: "Yes, I got those three!",
                                reply: [
                                    { text: "Perfect!", image: "imgSmile", sound: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "No, not exactly.",
                                reply: [
                                    { text: "", image: "imgAngryCat", sound: "" },
                                    { text: "Once you are ready, contact customer support again.", image: "", sound: "" }
                                ],
                                damage: 3
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "There are two boxes:", image: "", sound: "" },
                            { text: "Box 1", image: "imgPackage1", sound: "" },
                            { text: "Box 2", image: "imgPackage2", sound: "" },
                            { text: "BUT, you can only have ONE!", image: "", sound: "" },
                            { text: "Which box would you pick?", image: "", sound: "" }
                        ],
                        choices: [
                            {
                                label: "Box 1",
                                reply: [
                                    { text: "Excellent choice!", image: "", sound: "" },
                                    { text: "Open the box 1 now!", image: "", sound: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "Box 2",
                                reply: [
                                    { text: "Terrific choice!", image: "", sound: "" },
                                    { text: "Open the box 2 now!", image: "", sound: "" }
                                ],
                                damage: 0
                            }
                        ]
                    }
                ],
                outro: [
                    { text: "It was a pleasure assisting you today!", image: "", sound: "" }
                ]
            },

            {
                npcName: "Santa",
                intro: [
                    { text: "HO HO HO", image: "", sound: "" },
                    { text: "", image: "imgDancingSanta", sound: "" }
                ],
                questions: [
                    {
                        bubbles: [
                            { text: "What are you waiting for?", image: "", sound: "" },
                            { text: "Go open all the other boxes!", image: "", sound: "" }
                        ],
                        choices: [
                            {
                                label: "But one of your elf told me I can only have one.",
                                reply: [
                                    { text: "Forget what he said! I'm the boss!", image: "", sound: "" },
                                    { text: "Open them all!", image: "", sound: "" }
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
                    { text: "", image: "imgSanta", sound: "" }
                ]
            },

            {
                npcName: npc,
                intro: [
                    { text: "Merry Christmas!", image: "", sound: "" },
                    { text: "This is " + npc + " from North Pole customer support.", image: elfImg, sound: "" }
                ],
                questions: [
                    {
                        bubbles: [
                            { text: "How can I assist you today?", image: "", sound: "" }
                        ],
                        choices: [
                            {
                                label: "How can I open box3? I don't know the password.",
                                reply: [
                                    { text: "Ahhh I see, you forgot your password!", image: "", sound: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "In that case, we will start a password recovery procedure.", image: "", sound: "" },
                            { text: "I just need to check your identity.", image: "", sound: "" },
                            { text: "What is your name? (hint: Korean passport)", image: "", sound: "" }
                        ],
                        choices: [
                            {
                                label: "엘리자베트",
                                reply: [
                                    { text: "Elizabeth? Your majesty?", image: "queenOfEngland", sound: "" },
                                    { text: "Sorry, your identity doesn't match.", image: "", sound: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "엘리자베타",
                                reply: [
                                    { text: "Elizabetta? Italian footballer?", image: "italianFootballer", sound: "" },
                                    { text: "Sorry, your identity doesn't match.", image: "", sound: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "엘리자베테",
                                reply: [
                                    { text: "Perfect! That match your name!", image: "", sound: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "Now I'm going to ask a few questions that you would know if you are Elizabete.", image: "", sound: "" },
                            { text: "How many rocks did Santa send you?", image: "", sound: "" },
                            { text: "(hint: The Rock)", image: "imgTheRock", sound: "" }
                        ],
                        choices: [
                            {
                                label: "13",
                                reply: [
                                    { text: "Sorry, I guess you are not the Elizabete.", image: "", sound: "" },
                                    { text: "(hint: wooden box and walnut jar)", image: "", sound: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "14",
                                reply: [
                                    { text: "Sorry, I guess you are not the Elizabete.", image: "", sound: "" },
                                    { text: "(hint: wooden box and walnut jar)", image: "", sound: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "15",
                                reply: [
                                    { text: "Sorry, I guess you are not the Elizabete.", image: "", sound: "" },
                                    { text: "(hint: wooden box and walnut jar)", image: "", sound: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "16",
                                reply: [
                                    { text: "Spot on!", image: "", sound: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },

                    {
                        bubbles: [
                            { text: "Now, question about your Dog.", image: "", sound: "" },
                            { text: "Which photo did you take last year?", image: "", sound: "" },
                            { text: "Rocky 1", image: "imgDogNoHat", sound: "" },
                            { text: "Rocky 2", image: "imgDogSunGlasses", sound: "" },
                            { text: "Rocky 3", image: "imgDogOg", sound: "" },
                            { text: "Rocky 4", image: "imgDogSantaHat", sound: "" }
                        ],
                        choices: [
                            {
                                label: "Rocky 1",
                                reply: [
                                    { text: "NO! You did not take this photo!", image: "", sound: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "Rocky 2",
                                reply: [
                                    { text: "NO! You did not take this photo!", image: "", sound: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "Rocky 3",
                                reply: [
                                    { text: "Exactly!", image: "", sound: "" },
                                    { text: "You took this photo last Christmas (2025).", image: "", sound: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "Rocky 4",
                                reply: [
                                    { text: "NO! You did not take this photo!", image: "", sound: "" }
                                ],
                                damage: 3
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "Ok, now the music.", image: "", sound: "" },
                            { text: "Which song is not sang by Kanye West AI?", image: "", sound: "" },
                            { text: "Song 1", image: "", sound: "sndKanyeJesusWalk" },
                            { text: "Song 2", image: "", sound: "sndTravisFollowGod" },
                            { text: "Song 3", image: "", sound: "sndKanyeGodIs" },
                            { text: "Song 4", image: "", sound: "sndKanyeFlashingLight" }
                        ],
                        choices: [
                            {
                                label: "Song 1",
                                reply: [
                                    { text: "'Jesus Walk' sang by Motown Kanye AI.", image: "", sound: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "Song 2",
                                reply: [
                                    { text: "Sharp ear!", image: "", sound: "" },
                                    { text: "Yes, the song was 'Follow God' but covered by Kid Travis.", image: "", sound: "" }
                                ],
                                damage: 0 
                            },
                            {
                                label: "Song 3",
                                reply: [
                                    { text: "'God Is' sang by Blues Kanye AI.", image: "", sound: "" }
                                ],
                                damage: 3 
                            },
                            {
                                label: "Song 4",
                                reply: [
                                    { text: "'Flashing Light' sang by Jazz Kanye AI.", image: "", sound: "" }
                                ],
                                damage: 3
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "One last question.", image: "", sound: "" },
                            { text: "Why does Bug likes you?", image: "", sound: "" }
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
                    { text: "Certainly.", image: "", sound: "" },
                    { text: "I now verify that you are indeed Elizabete.", image: "", sound: "" },
                    { text: "The password for box3 is:", image: "", sound: "" },
                    { text: "Your birthday (Month, day).", image: "", sound: "" },
                    { text: "Unlock the box and open it by sliding lid up.", image: "imgSlidingLid", sound: "" },
                    { text: "It was a pleasure assisting you today!", image: "", sound: "" }
                ]
            }
        ];
    }
}
