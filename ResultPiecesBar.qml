import QtQuick

Rectangle {
    id: resultContainer
    height: resultPiecesBar.height
    width: resultPiecesBar.width

    color : "lightgrey"

    property var p1result: resultPiecesBar.piece1
    property var p2result: resultPiecesBar.piece2
    property var p3result: resultPiecesBar.piece3
    property var p4result: resultPiecesBar.piece4

    function reset(){
        setAverageColors();
        resultHide.visible = true;
    }

    function revealResult(){
        resultHide.visible = false;
    }

    function idToColor(id){
        switch(id){
        case 0 : return "white";
        case 1 : return "pink";
        case 2 : return "yellow";
        case 3 : return "blue";
        case 4 : return "red";
        case 5 : return "green";
        }
    }

    function setResultColors(color1,color2,color3,color4){
        console.log("Result : "+color1+" "+color2+" "+color3+" "+color4)
        resultPiecesBar.setColors(color1,color2,color3,color4)
        p1result = resultPiecesBar.piece1
        p2result = resultPiecesBar.piece2
        p3result = resultPiecesBar.piece3
        p4result = resultPiecesBar.piece4
    }

    function setAverageColors(){
        var colorId1 = Math.floor(Math.random()*6);
        var colorId2 = Math.floor(Math.random()*6);
        var colorId3 = Math.floor(Math.random()*6);
        var colorId4 = Math.floor(Math.random()*6);

        // var colorId1 = 0;
        // var colorId2 = 2;
        // var colorId3 = 5;
        // var colorId4 = 2;

        console.log("Colors : "+colorId1+" "+colorId2+" "+colorId3+" "+colorId4)

        setResultColors(idToColor(colorId1),
                        idToColor(colorId2),
                        idToColor(colorId3),
                        idToColor(colorId4)
                        )
    }

    PiecesBar{
        id: resultPiecesBar
        Component.onCompleted: {
            // var colorId1 = Math.floor(Math.random()*6);
            // var colorId2 = Math.floor(Math.random()*6);
            // var colorId3 = Math.floor(Math.random()*6);
            // var colorId4 = Math.floor(Math.random()*6);

            // console.log("Colors : "+colorId1+" "+colorId2+" "+colorId3+" "+colorId4)

            // setResultColors(idToColor(colorId1),
            //                 idToColor(colorId2),
            //                 idToColor(colorId3),
            //                 idToColor(colorId4)
            //                 )
            setAverageColors();
        }
    }
    Rectangle{
        id: resultHide
        height: resultPiecesBar.height - 10
        width: resultPiecesBar.width -  10
        anchors.top : resultPiecesBar.top
        anchors.topMargin: 5
        anchors.left : resultPiecesBar.left
        anchors.leftMargin: 5
        radius: 10
        color: "lightgrey"
    }
}
