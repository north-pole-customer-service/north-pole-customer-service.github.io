class EpisodeData {
    public static function getAll():Array {
        return [
            {
                npcName: "ELF333",
                intro: "Hey! How's it going?",
                outro: "Nice work—you got them all.",
                questions: [
                    {
                        prompt: "What was sitting on the desk in the photo?",
                        image: "ImgSurprised",
                        choices: ["A brass key", "A torn note", "A cold coffee mug"],
                        correct: "A torn note",
                        retryHint: "Look closer at the paper—try again.",
                        points: 1
                    },
                    {
                        prompt: "Which way did ELF333 go after locking the door?",
                        image: "",
                        choices: ["Up to the roof", "Down to the basement", "Out the back alley"],
                        correct: "Down to the basement",
                        retryHint: "Not quite—check the footsteps again.",
                        points: 1
                    }
                ]
            },
            {
                npcName: "ELF333",
                intro: "Round two.",
                outro: "See you in the next thread.",
                questions: [
                    {
                        prompt: "Ready for the final lock code: 3 - 7 - ?",
                        image: "",
                        choices: ["1", "5", "9"],
                        correct: "1",
                        retryHint: "Close, but check the pattern one more time.",
                        points: 2
                    }
                ]
            }
        ];
    }
}
