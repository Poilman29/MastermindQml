import QtQuick

Piece{
    id: draggablePiece
    // size : 40
    MouseArea{
        anchors.fill : parent
        drag.target: draggablePiece
        drag.axis: Drag.XAndYAxis

        onReleased: {
            playerChosenPiecesBar.checkPosition(draggablePiece)
            draggablePiece.x = 0
            draggablePiece.y = 0
        }
    }
}
