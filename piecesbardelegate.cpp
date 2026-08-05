#include "piecesbardelegate.h"

PiecesBarDelegate::PiecesBarDelegate(QObject *parent)
    : QObject{parent}
{}


QColor PiecesBarDelegate::getColor1()
{
    return m_color1;
}
void PiecesBarDelegate::setColor1(QColor color)
{
    m_color1 = color;
}

QColor PiecesBarDelegate::getColor2()
{
    return m_color2;
}
void PiecesBarDelegate::setColor2(QColor color)
{
    m_color2 = color;
}

QColor PiecesBarDelegate::getColor3()
{
    return m_color3;
}
void PiecesBarDelegate::setColor3(QColor color)
{
    m_color3 = color;
}

QColor PiecesBarDelegate::getColor4()
{
    return m_color4;
}
void PiecesBarDelegate::setColor4(QColor color)
{
    m_color4 = color;
}
