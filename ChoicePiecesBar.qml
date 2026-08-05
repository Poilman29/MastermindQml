import QtQuick

Rectangle{
    id : choicePiecesBar
    width: pieceSize * ( (1.5 * 6) + 0.5)
    height: pieceSize * 1.5
    color: "whitesmoke"
    anchors.leftMargin: pieceSize

    Row{
        id : choicePiecesRow
        spacing: pieceSize / 2
        anchors.left: parent.left
        anchors.leftMargin: pieceSize /4
        anchors.top: parent.top
        anchors.topMargin: pieceSize / 4

        Piece{
            id: pieceWContainer
            DraggablePiece{ id:pieceW ; color:"white" }
        }
        Piece{
            id: piecePContainer
            DraggablePiece{ id:pieceP ; color:"pink" }
        }
        Piece{
            id: pieceYContainer
            // size : 40
            DraggablePiece{ id:pieceY ; color:"yellow" }
        }
        Piece{
            id: pieceBContainer
            DraggablePiece{ id: pieceB ; color: "blue" }
        }
        Piece{
            id: pieceRContainer
            DraggablePiece{ id: pieceR ; color: "red" }
        }
        Piece{
            id: pieceGcontainer
            DraggablePiece{ id: pieceG ; color: "green" }
        }
    }
}
