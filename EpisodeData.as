class EpisodeData {
    private static function pickRandom(list:Array):String {
        return list[Math.floor(Math.random() * list.length)];
    }

    public static function getAll():Array {
        var npc:String = "ELF" + String(Math.floor(Math.random() * 1000)+100);
        var elfImg:String = pickRandom(["babyElf", "coolElf", "oldElf", "realElf", "houseElf", "scaryElf", "thorElf", "pixarElf"]);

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
                            { text: "BUT, only ONE of them was made in the North Pole!", image: "" },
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
                npcName: "Grinch",
                intro: [
                    { text: "Well, Well", image: "" },
                    { text: "If you lie, you don't deserve a gift.", image: "babyElf" }
                ],
                questions: [
                    {
                        bubbles: [
                            { text: "", image: "" }
                        ],
                        choices: [
                            {
                                label: "",
                                reply: [
                                    { text: "Oh my Santa!!", image: "" }
                                ],
                                damage: 0
                            }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "How many reindeers are on the packages?", image: "imgSurprised" }
                        ],
                        choices: [
                            {
                                label: "7",
                                reply: [
                                    { text: "Perfect!", image: "" }
                                ],
                                damage: 0
                            },
                            {
                                label: "8",
                                reply: [
                                    { text: "Hmm... Can you check again?", image: "" },
                                    { text: "Once you are ready, please contact customer support again.", image: "" }
                                ],
                                damage: 3
                            },
                            {
                                label: "9",
                                reply: [
                                    { text: "Hmm... Can you check again?", image: "" },
                                    { text: "Once you are ready, please contact customer support again.", image: "" }
                                ],
                                damage: 3
                            }
                        ]
                    }
                ],
                outro: [
                    { text: "And I'm not sure about the other package. It seems like someone else sent it to you.", image: "" },
                    { text: "It was a pleasure assisting you today!", image: "" }
                ]
            }
        ];
    }
}
