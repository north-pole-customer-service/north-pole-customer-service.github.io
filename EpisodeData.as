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
                                    { text: "You must be the Elizabete Knope!!", image: "" }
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
                                label: "How can I open box 3? I don't know the password.",
                                reply: [
                                    { text: "Ahhh I see, you forgot your password!", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "In that case, we will start a password recovery procedure", image: "" },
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
                                    { text: "Yes! Thank you.", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    }
                ],
                outro: [
                    { text: "It was a pleasure assisting you today!", image: "" }
                ]
            }
        ];
    }
}
