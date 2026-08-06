import QtQuick

Rectangle{
    id : piecesBar
    width: pieceSize*6
    height: pieceSize*3/2
    anchors.leftMargin: pieceSize/2
    color: "whitesmoke"

    property var piece1: piece1
    property var piece2: piece2
    property var piece3: piece3
    property var piece4: piece4

    function setChoices(p1, p2, p3, p4){
        //console.log("Entering PieceBar : try to set colors "+p1.color, p2.color, p3.color, p4.color)

        piece1.color = p1.color
        piece2.color = p2.color
        piece3.color = p3.color
        piece4.color = p4.color
    }

    function setColors(color1,color2,color3,color4){
        piece1.color = color1
        piece2.color = color2
        piece3.color = color3
        piece4.color = color4
    }

    function reset(){
        //console.log("Entering PieceBar : try to reset colors "+p1.color, p2.color, p3.color, p4.color)

        piece1.color = "lightgrey"
        piece2.color = "lightgrey"
        piece3.color = "lightgrey"
        piece4.color = "lightgrey"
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
}
