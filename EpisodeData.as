class EpisodeData {
    public static function getAll():Array {
        return [
            {
                npcName: "ELF333",
                intro: [
                    { text: "Hey! How's it going?", image: "" },
                    { text: "Pulling up the case notes now.", image: "" }
                ],
                outro: [
                    { text: "Nice work—you got them all.", image: "" },
                    { text: "I'll file this before the next shift.", image: "" }
                ],
                questions: [
                    {
                        bubbles: [
                            { text: "Hold on, let me send the photo I took.", image: "" },
                            { text: "What was sitting on the desk?", image: "ImgSurprised" }
                        ],
                        choices: [
                            { label: "A brass key", reply: "No key in the frame, though it's shiny.", points: 0 },
                            { label: "A torn note", reply: "Good eye—that scrap had the initials.", points: 2 },
                            { label: "A cold coffee mug", reply: "Close to the edge, not what I meant.", points: 1 }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "Ready for the final lock code: 3 - 7 - ?", image: "" }
                        ],
                        choices: [
                            { label: "1", reply: "Spot on. Lock's open.", points: 2 },
                            { label: "5", reply: "Off by a bit, moving on.", points: 0 },
                            { label: "9", reply: "Too high, let's keep going.", points: 0 }
                        ]
                    }
                ]
            }
        ];
    }
}
