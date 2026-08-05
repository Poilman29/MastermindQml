import QtQuick

Rectangle{
    id : playerChosenPiecesBar
    color: "whitesmoke"
    width: pieceSize * (1.5 * 4)
    height: pieceSize * 1.5

    property var p1 : piece1
    property var p2 : piece2
    property var p3 : piece3
    property var p4 : piece4

    property bool p1Chosen : false
    property bool p2Chosen : false
    property bool p3Chosen : false
    property bool p4Chosen : false

    function setEndGame(hasWon){
        if(hasWon){
            endGameContainer.visible = true;
            endGameText.text = "YOU WIN !!!";
        }
        else{
            endGameContainer.visible = true;
            endGameText.text = "YOU LOOSE !!!";
        }
    }

    function checkPosition(piece){
        var piece1Coord = piece1.mapToGlobal(0,0);
        var piece2Coord = piece2.mapToGlobal(0,0);
        var piece3Coord = piece3.mapToGlobal(0,0);
        var piece4Coord = piece4.mapToGlobal(0,0);

        var pieceCoord = piece.mapToGlobal(0,0);


        if( (pieceCoord.x > piece1Coord.x - piece1.width) && (pieceCoord.x <  piece1Coord.x+piece1.width) &&
            (pieceCoord.y > piece1Coord.y - piece1.height ) && (pieceCoord.y <  piece1Coord.y+piece1.height)
           ){
                p1 = piece
                playerChosenPiecesBar.setChoice(piece1,piece)
                p1Chosen = true
            }
        else if((pieceCoord.x > piece2Coord.x - piece2.width) && (pieceCoord.x <  piece2Coord.x+piece2.width) &&
                (pieceCoord.y > piece2Coord.y - piece2.width) && (pieceCoord.y <  piece2Coord.y+piece2.height)
           ){
                p2 = piece
                playerChosenPiecesBar.setChoice(piece2,piece)
                p2Chosen = true
            }
        else if((pieceCoord.x > piece3Coord.x - piece3.width) && (pieceCoord.x <  piece3Coord.x+piece3.width) &&
                (pieceCoord.y > piece3Coord.y - piece3.width) && (pieceCoord.y <  piece3Coord.y+piece3.height)
           ){
                p3 = piece
                playerChosenPiecesBar.setChoice(piece3,piece)
                p3Chosen = true
            }
        else if((pieceCoord.x > piece4Coord.x - piece4.width) && (pieceCoord.x <  piece4Coord.x+piece4.width) &&
                (pieceCoord.y > piece4Coord.y - piece4.width) && (pieceCoord.y <  piece4Coord.y+piece4.height)
           ){
                p4 = piece
                playerChosenPiecesBar.setChoice(piece4,piece)
                p4Chosen = true;
            }
    }

    function setChoice(pieceId,pieceColor){
        pieceId.color = pieceColor.color;
    }

    function reset(){
        piece1.color = "lightgrey";
        piece2.color = "lightgrey";
        piece3.color = "lightgrey";
        piece4.color = "lightgrey";
        p1Chosen = false
        p2Chosen = false
        p3Chosen = false
        p4Chosen = false
        endGameContainer.visible = false;
    }

    Row{
        id : piecesRow
        spacing: pieceSize / 2
        anchors.left: parent.left
        anchors.leftMargin: pieceSize / 4
        anchors.top: parent.top
        anchors.topMargin: pieceSize / 4

        Piece { id: piece1 }
        Piece { id: piece2 }
        Piece { id: piece3 }
        Piece { id: piece4 }
    }
    Rectangle{
        id: endGameContainer
        anchors.fill: piecesRow
        color: "whitesmoke"
        visible:false

        Text{
            id: endGameText
            text: "Hello World!"
            font.family: "Helvetica"
            font.pointSize: 22
            color: "red"
        }
    }
}
