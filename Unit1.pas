unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TForm1 = class(TForm)
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    ComboBox1: TComboBox;
    Panel1: TPanel;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Edit1: TEdit;
    procedure ComboBox1Change(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

type
TIconTypes = array[0..8] of PWideChar;
TCursorTypes = array[0..12] of PWideChar;
const
IconTypes: TIconTypes = (IDI_APPLICATION,IDI_ASTERISK,IDI_ERROR,
IDI_EXCLAMATION,IDI_HAND,IDI_INFORMATION,
IDI_QUESTION,IDI_WARNING,IDI_WINLOGO);
CursorTypes: TCursorTypes = (IDC_ARROW,IDC_IBEAM,IDC_WAIT,IDC_CROSS,
IDC_UPARROW,IDC_SIZENWSE,IDC_SIZENESW,
IDC_SIZEWE,IDC_SIZENS,IDC_SIZEALL,
IDC_NO,IDC_APPSTARTING,IDC_HELP);

procedure TForm1.ComboBox1Change(Sender: TObject);
var
TheIcon: HICON; {для хранения дескриптора иконки}
TheCursor: HCURSOR; {для хранения дескриптора курсора}
TheIconInfo: TIconInfo; {для хранения информации иконки или курсора}
begin
{стераем предыдущие изображения, если есть}
Image1.Canvas.Brush.Color:=clBtnFace;
Image1.Canvas.Fillrect(Image1.Canvas.Cliprect);
if TheIconInfo.hbmMask<>0 then DeleteObject(TheIconInfo.hbmMask);
if TheIconInfo.hbmColor<>0 then DeleteObject(TheIconInfo.hbmColor);
{если переключатем RadioButton выбраны иконки, то
 выдаем инормацию об иконке, выбранной в ComboBox...}
if RadioButton1.Checked then
  begin
  {загружаем выбранную системную иконку}
  TheIcon:=LoadIcon(0, IconTypes[ComboBox1.ItemIndex]);
  {заполняем информационную структуру об этой иконке}
  GetIconInfo(TheIcon, TheIconInfo);
  {прорисовывем иконку}
  DrawIconEx(Image1.Canvas.Handle,0,0,TheIcon,0,0,0,
  Image1.Canvas.Brush.Handle,DI_DEFAULTSIZE OR DI_NORMAL);
  end
else
  {...иначе, выдаем информацию о курсоре}
  begin
  {загружаем выбранный системный курсор}
  TheCursor:=LoadCursor(0, CursorTypes[ComboBox1.ItemIndex]);
  {заполняем информационную структуру об этом курсоре}
  GetIconInfo(TheCursor, TheIconInfo);
  {прорисовываем курсор}
  DrawIconEx(Image1.Canvas.Handle,0,0,TheCursor,0,0,0,
  Image1.Canvas.Brush.Handle,DI_DEFAULTSIZE OR DI_NORMAL);
  end;
{очищаем поле информации Edit}
Edit1.Clear;
{заполняем поле Edit информацией о курсоре или иконке}
if TheIconInfo.fIcon then
Edit1.Text := 'Это иконка: ' + IntToStr(TheIconInfo.xHotspot)+ 'x' +
    IntToStr(TheIconInfo.yHotspot)
else
Edit1.Text := 'Это курсор: ' + IntToStr(TheIconInfo.xHotspot)+ 'x' +
    IntToStr(TheIconInfo.yHotspot);
{выведем изображения с масками AND и OR}
Image2.Picture.Bitmap.Handle:=TheIconInfo.hbmMask;
Image3.Picture.Bitmap.Handle:=TheIconInfo.hbmColor;
end;


procedure TForm1.RadioButton1Click(Sender: TObject);
var i: integer;
s: string;
begin
ComboBox1.Clear;
ComboBox1.Items.Add('IDI_APPLICATION Пиктограмма приложения');
ComboBox1.Items.Add('IDI_ASTERISK Пиктограмма звездочки (буква i в круге)');
ComboBox1.Items.Add('IDI_ERROR Пикторгамма знака "СТОП"');
ComboBox1.Items.Add('IDI_EXCLAMATION Пиктограмма вопросительного знака');
ComboBox1.Items.Add('IDI_HAND Пиктограмма знака "СТОП"');
ComboBox1.Items.Add('IDI_INFORMATION Пиктограмма звездочки (буква i в круге)');
ComboBox1.Items.Add('IDI_QUESTION Пиктограмма вопросительного знака');
ComboBox1.Items.Add('IDI_WARNING Пиктограмма знака предупреждения');
ComboBox1.Items.Add('IDI_WINLOGO Пиктограмма эмблемы Windows');
ComboBox1.ItemIndex := 0;
ComboBox1Change(Sender)
end;


procedure TForm1.RadioButton2Click(Sender: TObject);
begin
ComboBox1.Clear;
ComboBox1.Items.Add('IDC_ARROW Курсор в форме стрели');
ComboBox1.Items.Add('IDC_IBEAM Курсор в форме двутавра');
ComboBox1.Items.Add('IDC_WAIT Курсор в форме песочных часов');
ComboBox1.Items.Add('IDC_CROSS Курсор в форме перекрестия');
ComboBox1.Items.Add('IDC_UPARROW Курсор со стрелкой вверх');
ComboBox1.Items.Add('IDC_SIZENWSE Двухконечный курсор размеров со стрелками влево вверх и вправо вниз');
ComboBox1.Items.Add('IDC_SIZENESW Двухконечный курсор размеров со стрелками вправо вверх и влево вниз');
ComboBox1.Items.Add('IDC_SIZEWE Двухконечный курсор размеров со стрелками влево и вправо');
ComboBox1.Items.Add('IDC_SIZENS Двухконечный курсор размеров со стрелками вверх и вниз');
ComboBox1.Items.Add('IDC_SIZEALL Четырехконечный курсор размеров, со стрелками вверх, вниз, влево, вправо');
ComboBox1.Items.Add('IDC_NO Курсор "НЕТ"');
ComboBox1.Items.Add('IDC_APPSTARTING Курсор запуска приложения');
ComboBox1.Items.Add('IDC_HELP Курсор справки');
ComboBox1.ItemIndex := 0;
ComboBox1Change(Sender)
end;

end.
