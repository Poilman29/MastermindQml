#ifndef PIECESBARDELEGATE_H
#define PIECESBARDELEGATE_H

#include <QObject>
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQmlEngine>
#include <QColor>

class PiecesBarDelegate : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QColor color1 READ getColor1 WRITE setColor1 NOTIFY color1Changed)
    Q_PROPERTY(QColor color2 READ getColor2 WRITE setColor2 NOTIFY color2Changed)
    Q_PROPERTY(QColor color3 READ getColor3 WRITE setColor3 NOTIFY color3Changed)
    Q_PROPERTY(QColor color4 READ getColor4 WRITE setColor4 NOTIFY color4Changed)
    QML_ELEMENT
public:
    explicit PiecesBarDelegate(QObject *parent = nullptr);

    QObject *piecesBarQmlObject;

    QColor getColor1();
    void setColor1(QColor color);

    QColor getColor2();
    void setColor2(QColor color);

    QColor getColor3();
    void setColor3(QColor color);

    QColor getColor4();
    void setColor4(QColor color);



private:
    QColor m_color1    ;
    QColor m_color2    ;
    QColor m_color3    ;
    QColor m_color4    ;


signals:
    void color1Changed();
    void color2Changed();
    void color3Changed();
    void color4Changed();
};

#endif // PIECESBARDELEGATE_H
