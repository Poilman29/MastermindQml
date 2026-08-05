import QtQuick

Rectangle{
    id: validatorButton
    height : pieceSize * 1.5
    width : pieceSize * 1.5
    color: "whitesmoke"

    Rectangle {
        height : parent.height - 5
        width : parent.width - 5
        anchors.centerIn: parent.Center
        //border.color: "black"
        //border.width: 1
        //radius : 3

        Image {
            id: validatorImage
            anchors.fill: parent
            source: "images/validate.png"
            //source: "qrc:/validate.png"
            // source: "qrc:/images/validate.png"
            MouseArea{
                anchors.fill : parent
                onClicked: {
                    // mvdlg.getMessage()
                    // console.log("Click on Validate")

                    // TODO reload the whole game
                    if(mainWindow.endGame === true){
                        console.log("RELOAD GAME")
                        piecesView.reset();
                        indicatorsView.reset();
                        resultPiecesBar.reset();
                        playerChosenPiecesBar.reset();
                        mainWindow.endGame = false;
                        validatorImage.source = "images/validate.png"
                    }

                    if( playerChosenPiecesBar.p1Chosen &&
                        playerChosenPiecesBar.p2Chosen &&
                        playerChosenPiecesBar.p3Chosen &&
                        playerChosenPiecesBar.p4Chosen
                        )
                    {
                        piecesView.setPieceBarColor(
                                                    playerChosenPiecesBar.p1,
                                                    playerChosenPiecesBar.p2,
                                                    playerChosenPiecesBar.p3,
                                                    playerChosenPiecesBar.p4
                                                    )

                        var combinaisonFound = indicatorsView.setIndicatorsSquareColor(playerChosenPiecesBar.p1,
                                                                playerChosenPiecesBar.p2,
                                                                playerChosenPiecesBar.p3,
                                                                playerChosenPiecesBar.p4,
                                                                resultPiecesBar.p1result,
                                                                resultPiecesBar.p2result,
                                                                resultPiecesBar.p3result,
                                                                resultPiecesBar.p4result)
                        piecesView.turn--;
                        playerChosenPiecesBar.reset()

                        if(combinaisonFound){
                            playerChosenPiecesBar.setEndGame(true);
                            mainWindow.endGame = true;
                            validatorImage.source = "images/refresh.png"
                        }
                        if(piecesView.turn === 0){
                            playerChosenPiecesBar.setEndGame(false);
                            mainWindow.endGame = true;
                            validatorImage.source = "images/refresh.png"
                        }
                    }

                    // mvdlg.checkColors(
                    //             playerChosenPiecesBar.p1Color,
                    //             playerChosenPiecesBar.p2Color,
                    //             playerChosenPiecesBar.p3Color,
                    //             playerChosenPiecesBar.p4Color
                    //             )
                }
            }
        }
    }
}
