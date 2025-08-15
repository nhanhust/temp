/*
Chuong trinh doc do am cua dat
Nguoi viet : Dao Van Nguyen
website : Chotroihn.vn
gmail : namlongshool98@gmail.com
*/
#include <REGX51.H>
//khai bao ket noi LCD
#define LCD_RS  P1_0	
#define LCD_EN  P1_1	 
#define LCD_D4  P1_4	 
#define LCD_D5  P1_5
#define LCD_D6  P1_6
#define LCD_D7  P1_7
//khai bao ket noi ADC0804
#define CTR_ADC0804_DATA P2
sbit CTR_ADC0804_CS = P3^0;
sbit CTR_ADC0804_RD = P3^1;
sbit CTR_ADC0804_WR = P3^2;
sbit CTR_ADC0804_INTR = P3^3;
//////////////////////////// Cac Ham thiet lap LCD///////////////////////////////////
void delay_us(unsigned int t)  // Ham tre micro giay
{
	unsigned int i;
	for(i=0;i<t;i++);
}
void delay_ms(unsigned int t)	// Ham tre mini giay
{
	unsigned int i,j;
	for(i=0;i<t;i++)
		for(j=0;j<125;j++);
}
// Ham cho phep hien thi len LCD
void CTR_LCD_Enable(void)
{
	LCD_EN = 1;
	delay_us(3);
	LCD_EN = 0;
	delay_us(50); 
}
// Ham gui 4 bit
void CTR_LCD_Send4Bit(unsigned char Data)
{
	LCD_D4 = Data & 0x01;
	LCD_D5 = (Data>>1)&1;
	LCD_D6 = (Data>>2)&1;
	LCD_D7 = (Data>>3)&1;
}
// Ham gui 1 Byte du lieu
void CTR_LCD_Send1Byte(unsigned char byte)
{
	CTR_LCD_Send4Bit(byte >>4);/* Gui 4 bit cao */
	CTR_LCD_Enable();
	CTR_LCD_Send4Bit(byte); /* Gui 4 bit thap*/
	CTR_LCD_Enable();
}
// Ham xoa man hinh
void CTR_LCD_xoamanhinh()
{
	CTR_LCD_Send1Byte(0x01);
	delay_us(10);
}
// Ham khoi tao LCD
void CTR_LCD_khoitao()
{
	CTR_LCD_Send4Bit(0x00);
	delay_ms(20);
	LCD_RS = 0;
	CTR_LCD_Send4Bit(0x03);	 // function setting
	CTR_LCD_Enable();
	delay_ms(5);
	CTR_LCD_Enable();
	delay_ms(100);
	CTR_LCD_Enable();
	CTR_LCD_Send4Bit(0x02);	// dua con tro ve dau man hinh
	CTR_LCD_Enable();
	CTR_LCD_Send1Byte(0x28);	// Function Setting(001D NF**) D=0(4bit), N=1(2hang), F=0(5x8), **=00	
	CTR_LCD_Send1Byte(0x0C); // Bat hien thi, tat con tro
	CTR_LCD_Send1Byte(0x06);
	CTR_LCD_xoamanhinh();
	delay_ms(20);
}
// Ham di chuyen con tro: row=0-1; col=0-15 (2 hang + 16 cot)
void CTR_LCD_chonvitri(unsigned char row, unsigned char col)
{
	unsigned char address;   
	if (row == 0) address = (0x80 + col);	 // row=0 - hang 1
    else address = (0xC0 + col);			 // row=1 - hang 2
    delay_us(1000);
    CTR_LCD_Send1Byte(address);
    delay_us(50);
}
// Ham hien thi ra man hinh chuoi ki tu
void CTR_LCD_guichuoi(char *s)
{
	while (*s)
	{
		LCD_RS=1;
		CTR_LCD_Send1Byte(*s);
		LCD_RS=0;
		s++;
	}
}
void CTR_LCD_guikitu(int s)
{
		LCD_RS=1;
		CTR_LCD_Send1Byte(s);
		LCD_RS=0;	
	
}
////////////////ket thuc cac ham thiet lap LCD/////////

/////////ham thiet lap ADC0804//////////////
unsigned char CTR_ADC0804_Read()
{
	unsigned char CTR_kq;

	// Chon chip
 	CTR_ADC0804_CS = 0;

	// Tao xung bat dau chuyen doi
	CTR_ADC0804_WR = 0;
	CTR_ADC0804_WR = 1;

	// Doi cho den khi chuyen doi xong
	while(CTR_ADC0804_INTR);

	// Doc gia tri sau khi chuyen doi
	CTR_ADC0804_RD = 0;
	CTR_kq = CTR_ADC0804_DATA;
	CTR_ADC0804_RD = 1;

	return CTR_kq;
}


////////  ham chinh/////////////////////////////////////////

void main()
{
	unsigned char doam,doam_phantram;

	CTR_LCD_khoitao();
	CTR_LCD_guichuoi("ChoTroiHn.Vn");
	
	while(1)
	{		
		doam = CTR_ADC0804_Read(); //do am co gia tri tu 0 den 255
		doam_phantram =100-(float)doam/2.55;
		CTR_LCD_chonvitri(1,0);
		CTR_LCD_guichuoi("Do Am : ");
		CTR_LCD_guikitu(doam_phantram/100+0x30);
		CTR_LCD_guikitu(doam_phantram%100/10+0x30);
		CTR_LCD_guikitu(doam_phantram%100%10+0x30);
		CTR_LCD_guikitu('%');
		delay_ms(500);
	}
}
