class EpisodeData {
    public static function getAll():Array {
        return [
            {
                npcName: "ELF333",
                intro: [
                    { text: "Merry Christmas!", image: "" },
                    { text: "This is Elf333 from North Pole customer support.", image: "babyElf" }
                ],
                outro: [
                    { text: "Santa sent you two packages this year.", image: "" },
                    { text: "", image: "imgPackage1" },
                    { text: "", image: "imgPackage2" },
                    { text: "Please open them now.", image: "" },
                    { text: "And I'm not sure about the other package. It seems like someone else sent it to you.", image: "" }
                ],
                questions: [
                    {
                        bubbles: [
                            { text: "How can I assist you on this joyful day?", image: "" }
                        ],
                        choices: [
                            { label: "Hi, I got 3 packages from the North Pole. Are all of them mine?", reply: "Oh my Santa!!", damage: 0 }
                        ]
                    },
                    {
                        bubbles: [
                            { text: "", image: "imgSurprised" },
                            { text: "You must be the Elizabete Knope!!", image: "" },
                            { text: "Did you get these packages?", image: "imgPackages" }
                        ],
                        choices: [
                            { label: "Yes!", reply: "Perfect!", damage: 0 },
                            { label: "No!", reply: "Hmm... Can you check again?", damage: 3 }
                        ]
                    }
                ]
            }
        ];
    }
}
