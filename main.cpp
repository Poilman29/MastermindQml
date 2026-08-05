#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQmlComponent>
#include <QList>

#include "mainviewdelegate.h"
#include "piecesbardelegate.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;



    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("MastermindQmlView", "Main");

    // Link PieceView QML to C++
    MainViewDelegate mvdlg(&app);
    engine.rootContext()->setContextProperty("mvdlg",&mvdlg);
    QQmlComponent component(&engine,
                            "/home/olivier/dev/mastermind/MastermindQml/MastermindQmlView/build/Desktop_Qt_6_9_0-Release/MastermindQmlView/PiecesView.qml");
    mvdlg.piecesViewQmlObject = component.create();

/*
    QList<PiecesBarDelegate*> pieceBarDelegateList;
    QList<QQmlComponent*> pieceBarComponentList;
    QString path{"/home/olivier/dev/mastermind/MastermindQml/MastermindQmlView/build/Desktop_Qt_6_9_0-Release/MastermindQmlView/PiecesBar.qml"};

    for(int i=0 ; i<10 ; i++){
        pieceBarDelegateList.emplace_back(new PiecesBarDelegate(&app));
        QString qml_name{"pbdlg"};
        qml_name += QString::number(i);
        engine.rootContext()->setContextProperty(qml_name,pieceBarDelegateList.last());
        pieceBarComponentList.emplace_back(new QQmlComponent(&engine,path));
        pieceBarDelegateList.last()->piecesBarQmlObject = pieceBarComponentList.last()->create();
    }

    mvdlg.piecesBarDelegateList = pieceBarDelegateList;
*/
    return app.exec();
}
