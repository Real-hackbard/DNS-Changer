unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient, Vcl.StdCtrls,
  IdDNSResolver, ActiveX, ComObj, ShellApi, Vcl.ExtCtrls, Vcl.ComCtrls,
  CommCtrl, Vcl.Buttons, Vcl.Menus, IniFiles, System.ImageList, Vcl.ImgList;

const
  MAX_ADAPTER_DESCRIPTION_LENGTH = 128;
  MAX_ADAPTER_NAME_LENGTH = 256;
  MAX_ADAPTER_ADDRESS_LENGTH = 8;

type
  PIP_ADDRESS_STRING = ^IP_ADDRESS_STRING;
  IP_ADDRESS_STRING = packed record
    acString: array [1..16] of AnsiChar;
  end;

  PIP_MASK_STRING = ^IP_MASK_STRING;
  IP_MASK_STRING = IP_ADDRESS_STRING;

  PIP_ADDR_STRING = ^IP_ADDR_STRING;
  IP_ADDR_STRING = packed record
    Next : PIP_ADDR_STRING;
    IpAddress: IP_ADDRESS_STRING;
    IpMask : IP_MASK_STRING;
    Context : DWORD;
  end;

  time_t = int64;

  PIP_ADAPTER_INFO = ^IP_ADAPTER_INFO;
  IP_ADAPTER_INFO = packed record
    Next : PIP_ADAPTER_INFO;
    ComboIndex : DWORD;
    AdapterName : array [1..MAX_ADAPTER_NAME_LENGTH + 4] of AnsiChar ;
    Description : array [1..MAX_ADAPTER_DESCRIPTION_LENGTH + 4] of AnsiChar;
    AddressLength : UINT;
    Address : array [1..MAX_ADAPTER_ADDRESS_LENGTH] of Byte;
    Index : DWORD;
    dwType : UINT;
    DhcpEnabled : UINT;
    CurrentIpAddress : PIP_ADDR_STRING;
    IpAddressList : IP_ADDR_STRING;
    GatewayList : IP_ADDR_STRING;
    DhcpServer : IP_ADDR_STRING;
    HaveWins : Boolean;
    PrimaryWinsServer : IP_ADDR_STRING;
    SecondaryWinsServer : IP_ADDR_STRING;
    LeaseObtained : time_t;
    LeaseExpires : time_t;
  end;

  function GetAdaptersInfo(const pAdapterInfo: PIP_ADAPTER_INFO; const pOutBufLen: PULONG): DWORD; stdcall;
    external 'IPHLPAPI.DLL' name 'GetAdaptersInfo';

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label21: TLabel;
    edDNS: TEdit;
    EdTimeOut: TEdit;
    Edit3: TEdit;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit4: TEdit;
    ComboBox2: TComboBox;
    Edit6: TEdit;
    BitBtn5: TBitBtn;
    ComboBox3: TComboBox;
    TabSheet2: TTabSheet;
    CheckBox1: TCheckBox;
    RadioGroup1: TRadioGroup;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    CheckBox5: TCheckBox;
    CheckBox6: TCheckBox;
    TabSheet3: TTabSheet;
    Image2: TImage;
    Button5: TButton;
    Panel3: TPanel;
    ListView1: TListView;
    IdDNSResolver: TIdDNSResolver;
    PopupMenu1: TPopupMenu;
    Remove1: TMenuItem;
    Clear1: TMenuItem;
    ReloadList1: TMenuItem;
    N2: TMenuItem;
    N1: TMenuItem;
    Grids1: TMenuItem;
    SortType1: TMenuItem;
    None1: TMenuItem;
    axt1: TMenuItem;
    Data1: TMenuItem;
    Both1: TMenuItem;
    Panel5: TPanel;
    Label5: TLabel;
    Label22: TLabel;
    DefaultList1: TMenuItem;
    Save1: TMenuItem;
    Label23: TLabel;
    ComboBox1: TComboBox;
    CheckBox7: TCheckBox;
    CheckBox8: TCheckBox;
    CheckBox9: TCheckBox;
    N4: TMenuItem;
    Label16: TLabel;
    Label17: TLabel;
    Label24: TLabel;
    SpeedBatchPrimaryIP1: TMenuItem;
    SpeedBatchSecondaryIP1: TMenuItem;
    Edit7: TEdit;
    Label9: TLabel;
    Label8: TLabel;
    Edit5: TEdit;
    ImageList1: TImageList;
    Memo2: TMemo;
    Splitter1: TSplitter;
    BitBtn12: TBitBtn;
    BitBtn7: TBitBtn;
    BitBtn2: TBitBtn;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    PopupMenu2: TPopupMenu;
    AddtoDNSServer2: TMenuItem;
    Resolve2: TMenuItem;
    PingDNSServer1: TMenuItem;
    FlushDNS1: TMenuItem;
    DHCPInfo1: TMenuItem;
    NetworkAdapterInformation1: TMenuItem;
    SpeedTest1: TMenuItem;
    N3: TMenuItem;
    N5: TMenuItem;
    Label25: TLabel;
    ScrollBar1: TScrollBar;
    Label26: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edDNSChange(Sender: TObject);
    procedure ListView1Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    procedure ComboBox2Change(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit4KeyPress(Sender: TObject; var Key: Char);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
    procedure EdTimeOutKeyPress(Sender: TObject; var Key: Char);
    procedure Edit2Change(Sender: TObject);
    procedure Edit4Change(Sender: TObject);
    procedure EdTimeOutChange(Sender: TObject);
    procedure edDNSKeyPress(Sender: TObject; var Key: Char);
    procedure Edit6KeyPress(Sender: TObject; var Key: Char);
    procedure Remove1Click(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure ReloadList1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ListView1Change(Sender: TObject; Item: TListItem;
      Change: TItemChange);
    procedure Grids1Click(Sender: TObject);
    procedure None1Click(Sender: TObject);
    procedure axt1Click(Sender: TObject);
    procedure Data1Click(Sender: TObject);
    procedure Both1Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
    procedure CheckBox5Click(Sender: TObject);
    procedure CheckBox6Click(Sender: TObject);
    procedure ComboBox3Change(Sender: TObject);
    procedure BitBtn12Click(Sender: TObject);
    procedure DefaultList1Click(Sender: TObject);
    procedure Save1Click(Sender: TObject);
    procedure CheckBox7Click(Sender: TObject);
    procedure CheckBox8Click(Sender: TObject);
    procedure CheckBox9Click(Sender: TObject);
    procedure SpeedBatchPrimaryIP1Click(Sender: TObject);
    procedure SpeedBatchSecondaryIP1Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure AddtoDNSServer2Click(Sender: TObject);
    procedure Resolve2Click(Sender: TObject);
    procedure PingDNSServer1Click(Sender: TObject);
    procedure FlushDNS1Click(Sender: TObject);
    procedure DHCPInfo1Click(Sender: TObject);
    procedure NetworkAdapterInformation1Click(Sender: TObject);
    procedure SpeedTest1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure ScrollBar1Change(Sender: TObject);
  private
    { Private-Deklarationen }
    function GetDetail(RR: TResultRecord): string;
    function DecodeSecToTime(Secs: Cardinal): string;
    procedure CaptureConsoleOutput(const ACommand, AParameters: String; AMemo: TMemo);
    procedure WriteOptions;
    procedure ReadOptions;
    procedure disable;
    procedure enable;
  public
    { Public-Deklarationen }
  end;

var
  Form1: TForm1;
  TIF : TIniFile;

implementation

{$R *.dfm}
procedure TForm1.WriteOptions;    // ################### Options Write
var OPT :string;
begin
   OPT := 'Options';

   if not DirectoryExists(GetCurrentDir + '\Data\Options\')
   then ForceDirectories(GetCurrentDir + '\Data\Options\');

   TIF := TIniFile.Create(GetCurrentDir + '\Data\Options\Options.ini');
   with TIF do
   begin
   WriteBool(OPT,'Gateway',CheckBox1.Checked);
   WriteBool(OPT,'AllowRecursiveQueries',CheckBox2.Checked);
   WriteBool(OPT,'SaveList',CheckBox3.Checked);
   WriteBool(OPT,'PacketDumps',CheckBox4.Checked);
   WriteBool(OPT,'RYPIPv4',CheckBox5.Checked);
   WriteBool(OPT,'ClearDNS',CheckBox6.Checked);
   WriteBool(OPT,'DHCP',CheckBox7.Checked);
   WriteBool(OPT,'PingPrimary',CheckBox8.Checked);
   WriteBool(OPT,'PingSecondary',CheckBox9.Checked);
   WriteInteger(OPT,'Timeout',ScrollBar1.Position);

   //WriteBool(OPT,'SaveOptions',CheckBox1.Checked);
   //WriteInteger(OPT,'Compress',Combobox1.ItemIndex);
   //WriteInteger(OPT,'Overlay',RadioGroup1.ItemIndex);
   Free;
   end;
end;

procedure TForm1.ReadOptions;    // ################### Options Read
var OPT:string;
begin
  OPT := 'Options';
  if FileExists(GetCurrentDir + '\Data\Options\Options.ini') then
  begin
  TIF:=TIniFile.Create(GetCurrentDir + '\Data\Options\Options.ini');
  with TIF do
  begin
  CheckBox1.Checked:=ReadBool(OPT,'Gateway',CheckBox1.Checked);
  CheckBox2.Checked:=ReadBool(OPT,'AllowRecursiveQueries',CheckBox2.Checked);
  CheckBox3.Checked:=ReadBool(OPT,'SaveList',CheckBox3.Checked);
  CheckBox4.Checked:=ReadBool(OPT,'PacketDumps',CheckBox4.Checked);
  CheckBox5.Checked:=ReadBool(OPT,'RYPIPv4',CheckBox5.Checked);
  CheckBox6.Checked:=ReadBool(OPT,'ClearDNS',CheckBox6.Checked);
  CheckBox7.Checked:=ReadBool(OPT,'DHCP',CheckBox7.Checked);
  CheckBox8.Checked:=ReadBool(OPT,'PingPrimary',CheckBox8.Checked);
  CheckBox9.Checked:=ReadBool(OPT,'PingSecondary',CheckBox9.Checked);
  ScrollBar1.Position:=ReadInteger(OPT,'Timeout',ScrollBar1.Position);

  //CheckBox1.Checked:=ReadBool(OPT,'SaveOptions',CheckBox1.Checked);
  //Combobox1.ItemIndex:=ReadInteger(OPT,'Compress',combobox1.ItemIndex);
  //RadioGroup1.ItemIndex:=ReadInteger(OPT,'Overlay',RadioGroup1.ItemIndex);
  Free;
  end;
  end;
end;

procedure TForm1.disable;
begin
  ComboBox3.Enabled := false; ComboBox1.Enabled := false;
  ComboBox2.Enabled := false;

  edDNS.Enabled := false; Edit6.Enabled := false; Edit3.Enabled := false;
  EdTimeOut.Enabled := false; Edit1.Enabled := false;
  Edit4.Enabled := false; Edit2.Enabled := false;
  Edit5.Enabled := false; Edit7.Enabled := false;

  Label21.Enabled := false; Label1.Enabled := false; Label4.Enabled := false;
  Label2.Enabled := false; Label11.Enabled := false; Label8.Enabled := false;
  Label23.Enabled := false; Label2.Enabled := false;
  Label7.Enabled := false; Label12.Enabled := false;

  BitBtn5.Enabled := false; BitBtn7.Enabled := false; BitBtn12.Enabled := false;
  SpeedButton2.Enabled := false;
end;

procedure TForm1.enable;
begin
  ComboBox3.Enabled := true; ComboBox1.Enabled := true;
  ComboBox2.Enabled := true;

  edDNS.Enabled := true; Edit6.Enabled := true; Edit3.Enabled := true;
  EdTimeOut.Enabled := true; Edit1.Enabled := true;
  Edit4.Enabled := true; Edit2.Enabled := true;
  Edit5.Enabled := true; Edit7.Enabled := true;

  Label21.Enabled := true; Label1.Enabled := true; Label4.Enabled := true;
  Label2.Enabled := true; Label11.Enabled := true; Label8.Enabled := true;
  Label23.Enabled := true; Label2.Enabled := true;
  Label7.Enabled := true; Label12.Enabled := true;

  BitBtn5.Enabled := true; BitBtn7.Enabled := true; BitBtn12.Enabled := true;
  SpeedButton2.Enabled := true;
end;

procedure GetConnectionNameInfo(List: TStrings);
var
  pAdapterList: PIP_ADAPTER_INFO;
  dwLenAdapter: DWORD;
  ErrorCode : DWORD;
begin
  List.Clear;
  pAdapterList := nil;
  dwLenAdapter := 0;

  ErrorCode := GetAdaptersInfo(pAdapterList, @dwLenAdapter);
  If ErrorCode <> ERROR_BUFFER_OVERFLOW then
    begin
      RaiseLastOSError(ErrorCode);

      exit;
    end;

  pAdapterList := AllocMem(dwLenAdapter);
  try
    ErrorCode := GetAdaptersInfo(pAdapterList, @dwLenAdapter);

    If ErrorCode <> ERROR_SUCCESS then
      begin
        RaiseLastOSError(ErrorCode);
        exit;
      end;

    while Assigned(pAdapterList) do
      begin
        List.Add(Format('AdapterName: %s', [String(pAdapterList.AdapterName)]));
        List.Add(Format('%s', [String(pAdapterList.Description)]));
        List.Add(Format('ComboIndex: %d', [pAdapterList.ComboIndex]));
        List.Add(Format('AddressLength: %d', [pAdapterList.AddressLength]));
        List.Add(Format('Address: %d', [UInt64(pAdapterList.Address)]));
        List.Add(Format('Index: %d', [pAdapterList.Index]));
        List.Add(Format('dwType: %d', [pAdapterList.dwType]));
        List.Add(Format('DhcpEnabled: %d', [pAdapterList.DhcpEnabled]));
        List.Add(Format('IpAddressList.IpAddress: %s', [String(pAdapterList.IpAddressList.IpAddress.acString)]));
        List.Add(Format('IpAddressList.IpMask: %s', [String(pAdapterList.IpAddressList.IpMask.acString)]));
        List.Add(Format('IpAddressList.Context: %d', [pAdapterList.IpAddressList.Context]));
        List.Add(Format('GatewayList.IpAddress: %s', [String(pAdapterList.GatewayList.IpAddress.acString)]));
        List.Add(Format('GatewayList.IpMask: %s', [String(pAdapterList.GatewayList.IpMask.acString)]));
        List.Add(Format('GatewayList.Context: %d', [pAdapterList.GatewayList.Context]));
        List.Add(Format('DhcpServer.IpAddress: %s', [String(pAdapterList.DhcpServer.IpAddress.acString)]));
        List.Add(Format('DhcpServer.IpMask: %s', [String(pAdapterList.DhcpServer.IpMask.acString)]));
        List.Add(Format('DhcpServer.Context: %d', [pAdapterList.DhcpServer.Context]));
        List.Add(Format('IpAddressList.HaveWins: %d', [Integer(pAdapterList.HaveWins)]));
        List.Add(Format('PrimaryWinsServer.IpAddress: %s', [String(pAdapterList.PrimaryWinsServer.IpAddress.acString)]));
        List.Add(Format('PrimaryWinsServer.IpMask: %s', [String(pAdapterList.PrimaryWinsServer.IpMask.acString)]));
        List.Add(Format('PrimaryWinsServer.Context: %d', [pAdapterList.PrimaryWinsServer.Context]));
        List.Add(Format('SecondaryWinsServer.IpAddress: %s', [String(pAdapterList.SecondaryWinsServer.IpAddress.acString)]));
        List.Add(Format('SecondaryWinsServer.IpMask: %s', [String(pAdapterList.SecondaryWinsServer.IpMask.acString)]));
        List.Add(Format('SecondaryWinsServer.Context: %d', [pAdapterList.SecondaryWinsServer.Context]));

        List.Add('-------------------------------------------------------');

        pAdapterList := pAdapterList.Next;
      end;
   finally
     FreeMem(pAdapterList);
   end;
end;

procedure GetConnectionNameList(List: TStrings);
var
  pAdapterList: PIP_ADAPTER_INFO;
  dwLenAdapter: DWORD;
  ErrorCode : DWORD;
begin
  List.Clear;
  pAdapterList := nil;
  dwLenAdapter := 0;

  ErrorCode := GetAdaptersInfo(pAdapterList, @dwLenAdapter);
  If ErrorCode <> ERROR_BUFFER_OVERFLOW then
    begin
      RaiseLastOSError(ErrorCode);

      exit;
    end;

  pAdapterList := AllocMem(dwLenAdapter);
  try
    ErrorCode := GetAdaptersInfo(pAdapterList, @dwLenAdapter);

    If ErrorCode <> ERROR_SUCCESS then
      begin
        RaiseLastOSError(ErrorCode);
        exit;
      end;

    while Assigned(pAdapterList) do
      begin
        //List.Add(Format('AdapterName: %s', [String(pAdapterList.AdapterName)]));
        List.Add(Format('%s', [String(pAdapterList.Description)]));
        {
        List.Add(Format('ComboIndex: %d', [pAdapterList.ComboIndex]));
        List.Add(Format('AddressLength: %d', [pAdapterList.AddressLength]));
        List.Add(Format('Address: %d', [UInt64(pAdapterList.Address)]));
        List.Add(Format('Index: %d', [pAdapterList.Index]));
        List.Add(Format('dwType: %d', [pAdapterList.dwType]));
        List.Add(Format('DhcpEnabled: %d', [pAdapterList.DhcpEnabled]));
        List.Add(Format('IpAddressList.IpAddress: %s', [String(pAdapterList.IpAddressList.IpAddress.acString)]));
        List.Add(Format('IpAddressList.IpMask: %s', [String(pAdapterList.IpAddressList.IpMask.acString)]));
        List.Add(Format('IpAddressList.Context: %d', [pAdapterList.IpAddressList.Context]));
        List.Add(Format('GatewayList.IpAddress: %s', [String(pAdapterList.GatewayList.IpAddress.acString)]));
        List.Add(Format('GatewayList.IpMask: %s', [String(pAdapterList.GatewayList.IpMask.acString)]));
        List.Add(Format('GatewayList.Context: %d', [pAdapterList.GatewayList.Context]));
        List.Add(Format('DhcpServer.IpAddress: %s', [String(pAdapterList.DhcpServer.IpAddress.acString)]));
        List.Add(Format('DhcpServer.IpMask: %s', [String(pAdapterList.DhcpServer.IpMask.acString)]));
        List.Add(Format('DhcpServer.Context: %d', [pAdapterList.DhcpServer.Context]));
        List.Add(Format('IpAddressList.HaveWins: %d', [Integer(pAdapterList.HaveWins)]));
        List.Add(Format('PrimaryWinsServer.IpAddress: %s', [String(pAdapterList.PrimaryWinsServer.IpAddress.acString)]));
        List.Add(Format('PrimaryWinsServer.IpMask: %s', [String(pAdapterList.PrimaryWinsServer.IpMask.acString)]));
        List.Add(Format('PrimaryWinsServer.Context: %d', [pAdapterList.PrimaryWinsServer.Context]));
        List.Add(Format('SecondaryWinsServer.IpAddress: %s', [String(pAdapterList.SecondaryWinsServer.IpAddress.acString)]));
        List.Add(Format('SecondaryWinsServer.IpMask: %s', [String(pAdapterList.SecondaryWinsServer.IpMask.acString)]));
        List.Add(Format('SecondaryWinsServer.Context: %d', [pAdapterList.SecondaryWinsServer.Context]));

        List.Add('-------------------------------------------------------');
         }
        pAdapterList := pAdapterList.Next;
      end;
   finally
     FreeMem(pAdapterList);
   end;
end;

function GetStatusCodeStr(statusCode:integer) : string;
begin
  case statusCode of
    0     : Result:='Success';
    11001 : Result:='Buffer Too Small';
    11002 : Result:='Destination Net Unreachable';
    11003 : Result:='Destination Host Unreachable';
    11004 : Result:='Destination Protocol Unreachable';
    11005 : Result:='Destination Port Unreachable';
    11006 : Result:='No Resources';
    11007 : Result:='Bad Option';
    11008 : Result:='Hardware Error';
    11009 : Result:='Packet Too Big';
    11010 : Result:='Request Timed Out';
    11011 : Result:='Bad Request';
    11012 : Result:='Bad Route';
    11013 : Result:='TimeToLive Expired Transit';
    11014 : Result:='TimeToLive Expired Reassembly';
    11015 : Result:='Parameter Problem';
    11016 : Result:='Source Quench';
    11017 : Result:='Option Too Big';
    11018 : Result:='Bad Destination';
    11032 : Result:='Negotiating IPSEC';
    11050 : Result:='General Failure'
    else
    result:='Unknow';
  end;
end;

procedure  Ping(const Address:string;Retries,BufferSize:Word);
var
  FSWbemLocator : OLEVariant;
  FWMIService   : OLEVariant;
  FWbemObjectSet: OLEVariant;
  FWbemObject   : OLEVariant;
  oEnum         : IEnumvariant;
  iValue        : LongWord;
  i             : Integer;

  PacketsReceived : Integer;
  Minimum         : Integer;
  Maximum         : Integer;
  Average         : Integer;
begin;
  PacketsReceived:=0;
  Minimum        :=0;
  Maximum        :=0;
  Average        :=0;

  Form1.Memo2.Lines.Add(Format('Pinging %s with %d bytes of data:',[Address,BufferSize]) + #13#10);

  FSWbemLocator := CreateOleObject('WbemScripting.SWbemLocator');
  FWMIService   := FSWbemLocator.ConnectServer('localhost', 'root\CIMV2', '', '');
  for i := 0 to Retries-1 do
  begin
    FWbemObjectSet:= FWMIService.ExecQuery(Format('SELECT * FROM Win32_PingStatus where Address=%s AND BufferSize=%d',[QuotedStr(Address),BufferSize]),'WQL',0);
    oEnum         := IUnknown(FWbemObjectSet._NewEnum) as IEnumVariant;
    if oEnum.Next(1, FWbemObject, iValue) = 0 then
    begin
      if FWbemObject.StatusCode=0 then
      begin
        if FWbemObject.ResponseTime>0 then
        Form1.Memo2.Lines.Add(Format('Reply from %s: bytes=%s time=%sms TTL=%s',[FWbemObject.ProtocolAddress,FWbemObject.ReplySize,FWbemObject.ResponseTime,FWbemObject.TimeToLive]))
        else
        Form1.Memo2.Lines.Add(Format('Reply from %s: bytes=%s time=<1ms TTL=%s',[FWbemObject.ProtocolAddress,FWbemObject.ReplySize,FWbemObject.TimeToLive]));
        Inc(PacketsReceived);
        if FWbemObject.ResponseTime>Maximum then
        Maximum:=FWbemObject.ResponseTime;
        if Minimum=0 then
        Minimum:=Maximum;
        if FWbemObject.ResponseTime<Minimum then
        Minimum:=FWbemObject.ResponseTime;
        Average:=Average+FWbemObject.ResponseTime;

      end
      else
      if not VarIsNull(FWbemObject.StatusCode) then
      Form1.Memo2.Lines.Add(Format('Reply from %s: %s',[FWbemObject.ProtocolAddress,GetStatusCodeStr(FWbemObject.StatusCode)]))
      else
      Form1.Memo2.Lines.Add(Format('Reply from %s: %s',[Address,'Error processing request']));
    end;
    FWbemObject:=Unassigned;
    FWbemObjectSet:=Unassigned;
  end;

  Form1.Memo2.Lines.Add('');
  Form1.Memo2.Lines.Add(Format('Ping statistics for %s:',[Address]));
  Form1.Memo2.Lines.Add(Format('    Packets: Sent = %d, Received = %d, Lost = %d (%d%% loss),',[Retries,PacketsReceived,Retries-PacketsReceived,Round((Retries-PacketsReceived)*100/Retries)]));
  if PacketsReceived>0 then
  begin
  Form1.Memo2.Lines.Add('Approximate round trip times in milli-seconds:');

   Form1.Memo2.Lines.Add(Format('    Minimum = %dms, Maximum = %dms, Average = %dms',[Minimum,Maximum,Round(Average/PacketsReceived)]));
  end;
end;

procedure  PingSpeed(const Address:string;Retries,BufferSize:Word);
var
  FSWbemLocator : OLEVariant;
  FWMIService   : OLEVariant;
  FWbemObjectSet: OLEVariant;
  FWbemObject   : OLEVariant;
  oEnum         : IEnumvariant;
  iValue        : LongWord;
  i             : Integer;
  PacketsReceived : Integer;
  Minimum : Integer;
  Maximum : Integer;
  Average : Integer;
begin;
  PacketsReceived:=0;
  Minimum        :=0;
  Maximum        :=0;
  Average        :=0;

  FSWbemLocator := CreateOleObject('WbemScripting.SWbemLocator');
  FWMIService   := FSWbemLocator.ConnectServer('localhost', 'root\CIMV2', '', '');
  for i := 0 to Retries-1 do
  begin
    FWbemObjectSet:= FWMIService.ExecQuery(Format('SELECT * FROM Win32_PingStatus where Address=%s AND BufferSize=%d',[QuotedStr(Address),BufferSize]),'WQL',0);
    oEnum         := IUnknown(FWbemObjectSet._NewEnum) as IEnumVariant;
    if oEnum.Next(1, FWbemObject, iValue) = 0 then
    begin
      if FWbemObject.StatusCode=0 then
      begin
        if FWbemObject.ResponseTime > 0 then
        //Form1.Memo2.Lines.Add(Format('Reply from %s: bytes=%s time=%sms TTL=%s',[FWbemObject.ProtocolAddress,FWbemObject.ReplySize,FWbemObject.ResponseTime,FWbemObject.TimeToLive]))
        Form1.StatusBar1.Panels[3].Text := Format('%s (ms)',[FWbemObject.ResponseTime])
        else
        //Form1.Memo2.Lines.Add(Format('<1ms',[]));
        Form1.StatusBar1.Panels[3].Text := Format('<1ms',[]);
        Inc(PacketsReceived);
        if FWbemObject.ResponseTime>Maximum then
        Maximum:=FWbemObject.ResponseTime;
        if Minimum=0 then
        Minimum:=Maximum;
        if FWbemObject.ResponseTime<Minimum then
        Minimum:=FWbemObject.ResponseTime;
        Average:=Average+FWbemObject.ResponseTime;

      end
      else
      //if not VarIsNull(FWbemObject.StatusCode) then
      //Form1.Memo2.Lines.Add(Format('Reply from %s: %s',[FWbemObject.ProtocolAddress,GetStatusCodeStr(FWbemObject.StatusCode)]))
      //else
      //Form1.Memo2.Lines.Add(Format('Reply from %s: %s',[Address,'Error processing request']));
    end;


    Form1.Label16.Caption := Format('%s',[FWbemObject.ResponseTime]);
    Form1.Label24.Caption := Format('%s',[FWbemObject.ResponseTime]);

    if Form1.Label24.Caption = '' then begin
    Form1.Label24.Caption := '0'; end;

    FWbemObject:=Unassigned;
    FWbemObjectSet:=Unassigned;
  end;
end;

procedure  PingSec(const Address:string;Retries,BufferSize:Word);
var
  FSWbemLocator : OLEVariant;
  FWMIService   : OLEVariant;
  FWbemObjectSet: OLEVariant;
  FWbemObject   : OLEVariant;
  oEnum         : IEnumvariant;
  iValue        : LongWord;
  i             : Integer;
  PacketsReceived : Integer;
  Minimum : Integer;
  Maximum : Integer;
  Average : Integer;
begin;
  PacketsReceived:=0;
  Minimum        :=0;
  Maximum        :=0;
  Average        :=0;

  FSWbemLocator := CreateOleObject('WbemScripting.SWbemLocator');
  FWMIService   := FSWbemLocator.ConnectServer('localhost', 'root\CIMV2', '', '');
  for i := 0 to Retries-1 do
  begin
    FWbemObjectSet:= FWMIService.ExecQuery(Format('SELECT * FROM Win32_PingStatus where Address=%s AND BufferSize=%d',[QuotedStr(Address),BufferSize]),'WQL',0);
    oEnum         := IUnknown(FWbemObjectSet._NewEnum) as IEnumVariant;
    if oEnum.Next(1, FWbemObject, iValue) = 0 then
    begin
      if FWbemObject.StatusCode=0 then
      begin
        if FWbemObject.ResponseTime > 0 then
        //Form1.Memo2.Lines.Add(Format('Reply from %s: bytes=%s time=%sms TTL=%s',[FWbemObject.ProtocolAddress,FWbemObject.ReplySize,FWbemObject.ResponseTime,FWbemObject.TimeToLive]))
        Form1.StatusBar1.Panels[5].Text := Format('%s (ms)',[FWbemObject.ResponseTime])
        else
        //Form1.Memo2.Lines.Add(Format('<1ms',[]));
        Form1.StatusBar1.Panels[5].Text := Format('<1ms',[]);

        Inc(PacketsReceived);
        if FWbemObject.ResponseTime>Maximum then
        Maximum:=FWbemObject.ResponseTime;
        if Minimum=0 then
        Minimum:=Maximum;
        if FWbemObject.ResponseTime<Minimum then
        Minimum:=FWbemObject.ResponseTime;
        Average:=Average+FWbemObject.ResponseTime;

      end
      else
      //if not VarIsNull(FWbemObject.StatusCode) then
      //Form1.Memo2.Lines.Add(Format('Reply from %s: %s',[FWbemObject.ProtocolAddress,GetStatusCodeStr(FWbemObject.StatusCode)]))
      //else
      //Form1.Memo2.Lines.Add(Format('Reply from %s: %s',[Address,'Error processing request']));
    end;

    Form1.Label17.Caption := Format('%s',[FWbemObject.ResponseTime]);
    Form1.Label24.Caption := Format('%s',[FWbemObject.ResponseTime]);

    FWbemObject:=Unassigned;
    FWbemObjectSet:=Unassigned;
  end;
end;

procedure TForm1.Button5Click(Sender: TObject);
var
  dwResult    : DWORD; dwLen       : DWORD;
  pAdapterWork : PIP_ADAPTER_INFO;
  pAdapterList : PIP_ADAPTER_INFO; iasWork : IP_ADDR_STRING;
begin
  pAdapterList := nil;
  dwLen       := 0;
  dwResult    := GetAdaptersInfo(pAdapterList,@dwLen);
  if dwResult = ERROR_BUFFER_OVERFLOW then
  begin
    pAdapterList := AllocMem(dwLen);
    try
      dwResult := GetAdaptersInfo(pAdapterList,@dwLen);
      if dwResult = ERROR_SUCCESS then
      begin
        pAdapterWork := pAdapterList;
        repeat

        //ShowMessage(trim(pAdapterWork.AdapterName)); //  interne Name
        Edit7.Text := trim(pAdapterWork.AdapterName);

          iasWork := pAdapterWork.GatewayList;
          while iasWork.Next <> nil do
          begin
            Edit5.Text := trim(iasWork.IpAddress.acString);

            iasWork := iasWork.Next^;
          end;
          Edit5.Text := trim(iasWork.IpAddress.acString);

          pAdapterWork := pAdapterWork.Next;
        until pAdapterWork = nil;
      end;
    finally
      FreeMem(pAdapterList,dwLen);
    end;
  end;
end;

procedure TForm1.CaptureConsoleOutput(const ACommand, AParameters: String; AMemo: TMemo);
 const
   CReadBuffer = 2400;
 var
   saSecurity: TSecurityAttributes;
   hRead: THandle;
   hWrite: THandle;
   suiStartup: TStartupInfo;
   piProcess: TProcessInformation;
   pBuffer: array[0..CReadBuffer] of AnsiChar;
   dRead: DWord;
   dRunning: DWord;
 begin
   saSecurity.nLength := SizeOf(TSecurityAttributes);
   saSecurity.bInheritHandle := True;
   saSecurity.lpSecurityDescriptor := nil;

   if CreatePipe(hRead, hWrite, @saSecurity, 0) then
   begin
     FillChar(suiStartup, SizeOf(TStartupInfo), #0);
     suiStartup.cb := SizeOf(TStartupInfo);
     suiStartup.hStdInput := hRead;
     suiStartup.hStdOutput := hWrite;
     suiStartup.hStdError := hWrite;
     suiStartup.dwFlags := STARTF_USESTDHANDLES or STARTF_USESHOWWINDOW;
     suiStartup.wShowWindow := SW_HIDE;

     if CreateProcess(nil, PChar(ACommand + ' ' + AParameters), @saSecurity,
       @saSecurity, True, NORMAL_PRIORITY_CLASS, nil, nil, suiStartup, piProcess)
       then
     begin
       repeat
         dRunning := WaitForSingleObject(piProcess.hProcess, 100);
         Application.ProcessMessages();
         repeat
           dRead := 0;
           ReadFile(hRead, pBuffer[0], CReadBuffer, dRead, nil);
           pBuffer[dRead] := #0;

           OemToAnsi(pBuffer, pBuffer);
           AMemo.Lines.Add(String(pBuffer));
         until (dRead < CReadBuffer);
       until (dRunning <> WAIT_TIMEOUT);
       CloseHandle(piProcess.hProcess);
       CloseHandle(piProcess.hThread);
     end;

     CloseHandle(hRead);
     CloseHandle(hWrite);
   end;
end;

procedure TForm1.CheckBox1Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.CheckBox2Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.CheckBox3Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.CheckBox4Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.CheckBox5Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.CheckBox6Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.CheckBox7Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.CheckBox8Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.CheckBox9Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.Clear1Click(Sender: TObject);
begin
  ListView1.Clear;
  StatusBar1.Panels[1].Text := IntToStr(ListView1.Items.Count);
end;

procedure TForm1.ComboBox1Change(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.ComboBox2Change(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.ComboBox3Change(Sender: TObject);
var  S, S1 : TStringList; i, j : Integer; LI : TListItem;
begin
  ListView1.Clear;
  S := TStringList.Create;
  S1 := TStringList.Create;
  if ComboBox3.ItemIndex = 0 then begin
  Label5.Caption := 'DNS - Servers : '; Label22.Caption := 'IPv4';
  try
  S.LoadFromFile(GetCurrentDir + '\Data\List\DomainsDNS-IPv4.ini');
  except ShowMessage('Cant find IPv4 List.ini!'); end;
  BitBtn5.Caption := '  Check IPv4 DNS';
  BitBtn7.Caption := 'Create IPv4 to DNS';
  BitBtn12.Caption := 'Delete IPv4 DNS';
  ComboBox1.Enabled := true; Label23.Enabled := true;
  end;

  if ComboBox3.ItemIndex = 1 then begin
  Label5.Caption := 'DNS - Servers : '; Label22.Caption := 'IPv6';
  try
  S.LoadFromFile(GetCurrentDir + '\Data\List\DomainsDNS-IPv6.ini');
  except ShowMessage('Cant find IPv6 List.ini!'); end;
  BitBtn5.Caption := '  Check IPv6 DNS';
  BitBtn7.Caption := 'Create IPv6 to DNS';
  BitBtn12.Caption := 'Delete IPv6 DNS';
  ComboBox1.Enabled := false; Label23.Enabled := false;
  end;

  For i:=0 to S.Count-1 do
   begin
   S1.CommaText := S.Strings[i];
   LI := ListView1.Items.Add;
    for j:=0 to S1.Count-1 do if j=0 then LI.Caption := S1.Strings[j] else
      LI.SubItems.Add(S1.Strings[j]);
      LI.SubItems.Add('-'); LI.SubItems.Add('-');
    S1.Clear;
  end;
  S1.Free; S.Free; Edit3.Clear; Edit6.Clear; edDNS.Clear;
  ListView1.Items[0].Selected := true;
  ListView1.OnClick(sender);
  StatusBar1.Panels[1].Text := IntToStr(ListView1.Items.Count);
  StatusBar1.SetFocus;
end;

procedure TForm1.AddtoDNSServer2Click(Sender: TObject);
var Item : TListItem;
    Column : TListColumn;
begin
   Item := ListView1.Items.Add;
   Item.Caption := Edit3.Text;
   Item.SubItems.Add(edDNS.Text);
   Item.SubItems.Add(Edit6.Text);
   Item.SubItems.Add('-');
   Item.SubItems.Add('-');

   ListView1.Items[ListView1.Items.Count-1].MakeVisible(true);
   ListView1.Items[ListView1.Items.Count-1].Selected := true;
   StatusBar1.Panels[1].Text := IntToStr(ListView1.Items.Count);
   StatusBar1.Panels[7].Text := AddtoDNSServer2.Caption;
   StatusBar1.SetFocus;
end;

procedure TForm1.axt1Click(Sender: TObject);
begin
  axt1.Checked := true;
   ListView1.SortType := stText;
end;

procedure TForm1.BitBtn5Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  Memo2.Clear;
  if ComboBox3.ItemIndex = 0 then begin
  Memo2.Lines.Add('IPv4 DNS-Server Information :');
  CaptureConsoleOutput('cmd /c', 'netsh interface ipv4 show dnsservers', Memo2);
  end;

  if ComboBox3.ItemIndex = 1 then begin
  Memo2.Lines.Add('IPv6 DNS-Server Information :');
  CaptureConsoleOutput('cmd /c', 'netsh interface ipv6 show addresses', Memo2);
  end;

  Application.ProcessMessages;
  Screen.Cursor := crDefault;
  StatusBar1.Panels[7].Text := BitBtn5.Caption;
  StatusBar1.SetFocus;
end;

procedure TForm1.BitBtn7Click(Sender: TObject);
begin
  if edDNS.Text = '' then begin
  ShowMessage('Type Primary IP to Create DNS-Server!'); Exit; end;

  Screen.Cursor := crHourGlass;

  if CheckBox6.Checked = true then begin
  FlushDNS1.Click; Sleep(500);
  end;

  if ComboBox3.ItemIndex = 1 then begin
  ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ipv6 add address "Ethernet" ' + edDNS.Text),
              nil, SW_HIDE);
  end;


  if ComboBox1.ItemIndex = 0 then begin
  ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip set dns "Ethernet" static ' + edDNS.Text),
              nil, SW_HIDE);
              if CheckBox1.Checked = true then begin
              ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + Edit5.Text),
              nil, SW_HIDE);
              end;
  end;

  if ComboBox1.ItemIndex = 1 then begin
  ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + edDNS.Text),
              nil, SW_HIDE);
              if CheckBox1.Checked = true then begin
              ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + Edit5.Text),
              nil, SW_HIDE);
              end;
  end;

  if ComboBox1.ItemIndex = 2 then begin
  ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip set dns "Ethernet" static ' + Edit6.Text),
              nil, SW_HIDE);
              if CheckBox1.Checked = true then begin
              ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + Edit5.Text),
              nil, SW_HIDE);
              end;
  end;

  if ComboBox1.ItemIndex = 3 then begin
  ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + Edit6.Text),
              nil, SW_HIDE);
              if CheckBox1.Checked = true then begin
              ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + Edit5.Text),
              nil, SW_HIDE);
              end;
  end;

  if ComboBox1.ItemIndex = 4 then begin
  ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip set dns "Ethernet" static ' + edDNS.Text),
              nil, SW_HIDE);
              ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + Edit6.Text),
              nil, SW_HIDE);
              if CheckBox1.Checked = true then begin
              ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + Edit5.Text),
              nil, SW_HIDE);
              end;
  end;

  if ComboBox1.ItemIndex = 5 then begin
  ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + edDNS.Text),
              nil, SW_HIDE);
              ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + Edit6.Text),
              nil, SW_HIDE);
              if CheckBox1.Checked = true then begin
              ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip add dns "Ethernet" ' + Edit5.Text),
              nil, SW_HIDE);
              end;
  end;

  if CheckBox7.Checked = true then begin
  ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ip set address name="Ethernet" DHCP'),
              nil, SW_HIDE);
  end;

  Sleep(1000);
  Beep;
  Screen.Cursor := crDefault;
  ShowMessage('DNS-Server IPs for ' + Label22.Caption + ' Created');
  BitBtn5.Click;
  StatusBar1.Panels[7].Text := 'DNS-Server IPs for ' + Label22.Caption + ' Created';
  StatusBar1.SetFocus;
end;

procedure TForm1.Both1Click(Sender: TObject);
begin
  Both1.Checked := true;
   ListView1.SortType := stBoth;
end;

function TForm1.GetDetail(RR: TResultRecord): string;
begin
  if (RR is TARecord) then
    Result := 'IP address = ' + TARecord(RR).IPAddress + #13 + #10;
  if (RR is TCNRecord) then
    Result := 'Name Server = ' + TCNRecord(RR).HostName + #13 + #10;;
  if (RR is THINFORecord) then
    Result := 'CPU =' + THINFORecord(RR).CPU + '; OS= ' + THINFORecord(RR).OS +
      #13 + #10;;
  if (RR is TMINFORecord) then
    Result := 'Responsible Email is: ' + TMINFORecord(RR)
      .ResponsiblePersonMailbox + #13 + #10;;
  if (RR is TMXRecord) then
    Result := 'Mail Server is: ' + TMXRecord(RR).ExchangeServer + #13 + #10;;
  if (RR is TNAMERecord) then
    Result := 'Name Server = ' + TNAMERecord(RR).HostName + #13 + #10;;
  if (RR is TNSRecord) then
    Result := 'Name Server = ' + TNSRecord(RR).HostName + #13 + #10;
  if (RR is TPTRRecord) then
    Result := 'PTR = ' + TPTRRecord(RR).HostName + #13 + #10;
  if (RR is TRDATARecord) then
    Result := 'IP address = ' + TRDATARecord(RR).IPAddress + #13 + #10;
  if (RR is TSOARecord) then
  begin
    Result := 'Primary Domain Server = ' + TSOARecord(RR).Primary + #13 + #10;
    Result := Result + 'ResponsiblePersion mail = ' + TSOARecord(RR)
      .ResponsiblePerson + #13 + #10;
    Result := Result + 'Serial = ' + IntToStr(TSOARecord(RR).Serial) +
      #13 + #10;
    Result := Result + 'Refresh = ' + IntToStr(TSOARecord(RR).Refresh) + ' (' +
      DecodeSecToTime(TSOARecord(RR).Refresh) + ')' + #13 + #10;
    Result := Result + 'Retry = ' + IntToStr(TSOARecord(RR).Retry) + ' (' +
      DecodeSecToTime(TSOARecord(RR).Retry) + ')' + #13 + #10;
    Result := Result + 'Expire = ' + IntToStr(TSOARecord(RR).Expire) + ' (' +
      DecodeSecToTime(TSOARecord(RR).Expire) + ')' + #13 + #10;
    Result := Result + 'default TTL = ' + IntToStr(TSOARecord(RR).MinimumTTL) +
      ' (' + DecodeSecToTime(TSOARecord(RR).MinimumTTL) + ')';
  end;

  if (RR is TTextRecord) then
    Result := TTextRecord(RR).Text.Text;
end;

procedure TForm1.Grids1Click(Sender: TObject);
begin
  Grids1.Checked := not Grids1.Checked;
  if Grids1.Checked = true then begin
  ListView1.GridLines := true; end else begin
  ListView1.GridLines := false; end;
end;

procedure TForm1.ListView1Change(Sender: TObject; Item: TListItem;
  Change: TItemChange);
begin
  if ListView1.Selected <> nil then begin
  Edit3.Text := ListView1.Selected.Caption;
  edDNS.Text := ListView1.Selected.SubItems[0];
  Edit6.Text := ListView1.Selected.SubItems[1];
  end;
end;

procedure TForm1.ListView1Click(Sender: TObject);
begin
  if ListView1.Selected <> nil then begin
  Edit3.Text := ListView1.Selected.Caption;
  edDNS.Text := ListView1.Selected.SubItems[0];
  Edit6.Text := ListView1.Selected.SubItems[1];
  StatusBar1.Panels[3].Text := ''; StatusBar1.Panels[5].Text := '';
  end;
end;

procedure TForm1.NetworkAdapterInformation1Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  Memo2.Clear;
  try
  GetConnectionNameInfo(Memo2.Lines);
  CaptureConsoleOutput('cmd /c', 'netsh interface show interface', Memo2);
  CaptureConsoleOutput('cmd /c', 'netsh int ipv6 show int level=verbose', Memo2);
  except
  end;
  Screen.Cursor := crDefault;
  StatusBar1.SetFocus;
end;

procedure TForm1.None1Click(Sender: TObject);
begin
   None1.Checked := true;
   ListView1.SortType := stNone;
end;

procedure TForm1.PageControl1Change(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

procedure TForm1.PingDNSServer1Click(Sender: TObject);
begin
  if edDNS.Text = '' then begin
  MessageBox(Form1.Handle,Pchar('Type Primary IP'),
  Pchar('Information'),MB_ICONINFORMATION + MB_SYSTEMMODAL + MB_SETFOREGROUND + MB_TOPMOST);
  Exit;
  end;

  Screen.Cursor := crHourGlass;
  StatusBar1.Panels[7].Text := 'Pinging please wait...';
  Memo2.Clear;
  disable;
  Sleep(ScrollBar1.Position);
  try
      if CheckBox8.Checked = true then begin
      Memo2.Lines.Add('');
      Memo2.Lines.Add('Domain : ' + Edit3.Text);
      Memo2.Lines.Add(''+#13#10);
      Memo2.Lines.Add('PRIMARY IP:');
      Ping(edDNS.Text, StrToInt(Edit4.Text), StrToInt(Edit2.Text));
      end;

      if CheckBox9.Checked = true then begin
      Memo2.Lines.Add('');
      Memo2.Lines.Add('Domain : ' + Edit3.Text);
      Memo2.Lines.Add(''+#13#10);
      Memo2.Lines.Add('SECONDARY IP:');
      Ping(Edit6.Text, StrToInt(Edit4.Text), StrToInt(Edit2.Text));
      end;
 except
    on E:Exception do
        ShowMessage('Socket Error I/O ' + E.Message);
 end;
 enable;
 Screen.Cursor := crDefault;
 StatusBar1.Panels[7].Text := 'Ping done';
 StatusBar1.SetFocus;
end;

procedure TForm1.ReloadList1Click(Sender: TObject);
var  S, S1 : TStringList; i, j : Integer; LI : TListItem;
begin
  ListView1.Clear;
  S := TStringList.Create;
  S1 := TStringList.Create;
  try
  if ComboBox3.ItemIndex = 0 then begin
  S.LoadFromFile(GetCurrentDir + '\Data\List\DomainsDNS-IPv4.ini');
  end;

  if ComboBox3.ItemIndex = 1 then begin
  S.LoadFromFile(GetCurrentDir + '\Data\List\DomainsDNS-IPv6.ini');
  end;
  except end;

  For i:=0 to S.Count-1 do
   begin
   S1.CommaText := S.Strings[i];
   LI := ListView1.Items.Add;
   for j:=0 to S1.Count-1 do if j=0 then LI.Caption := S1.Strings[j] else LI.SubItems.Add(S1.Strings[j]);
   S1.Clear;
  end;
  S1.Free; S.Free;
  StatusBar1.Panels[1].Text := IntToStr(ListView1.Items.Count);
  StatusBar1.Panels[7].Text := 'Reload DNS List ' + Label22.Caption;
end;

procedure TForm1.Remove1Click(Sender: TObject);
begin
   try
   ListView1.Selected.Delete;
   except
   end;
   StatusBar1.Panels[1].Text := IntToStr(ListView1.Items.Count);
end;

procedure TForm1.Resolve2Click(Sender: TObject);
var
  count: Integer;
begin
  Screen.Cursor := crHourGlass;
  Memo2.Clear;
  disable;
  //IdDNSResolver.IPVersion := Id_IPv6;
  try
  if CheckBox2.Checked = true then begin
  IdDNSResolver.AllowRecursiveQueries := true; end else begin
  IdDNSResolver.AllowRecursiveQueries := false; end;
  IdDNSResolver.Host := edDNS.Text;
  IdDNSResolver.Port := StrToInt(Edit1.Text);
  IdDNSResolver.WaitingTime := StrToInt(EdTimeOut.Text);
  IdDNSResolver.ClearInternalQuery;

  {
  case RadioGroup1.ItemIndex of
  0 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtName];
  1 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtSOA];
  2 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtNULL];
  3 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtWKS];
  4 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtHINFO];
  5 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtMINFO];
  6 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtTXT];
  7 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtNSAP];
  8 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtSIG];
  9 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtService];
  10 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtCERT];
  11 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtR40];
  12 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtOptional];
  13 : IdDNSResolver.QueryType := [TQueryRecordTypes.qtSTAR];
  end;
  }
  IdDNSResolver.QueryType := [TQueryRecordTypes.qtSOA];
  IdDNSResolver.Resolve(Edit3.Text);

  for count := 0 to IdDNSResolver.QueryResult.count - 1 do
  begin
    Memo2.Lines.Add(GetDetail(IdDNSResolver.QueryResult.Items[count]));
  end;

  except
     Screen.Cursor := crDefault;
     enable;
     Beep;
     ShowMessage('Socket Error I/O');
  end;

  Screen.Cursor := crDefault;
  enable;
  StatusBar1.Panels[7].Text := 'Resolve Information';
  StatusBar1.SetFocus;
end;

procedure TForm1.Save1Click(Sender: TObject);
var
  S : TStringList;
  i : Integer;
begin
S := TStringList.Create;
for i:=0 to ListView1.Items.Count-1 do
  begin
  S.Add(ListView1.Items.Item[i].Caption + ','+ListView1.Items.Item[i].SubItems.CommaText)
  end;
  try
  if ComboBox3.ItemIndex = 0 then begin
  S.SaveToFile(GetCurrentDir + '\Data\List\DomainsDNS-IPv4.ini');
  end;

  if ComboBox3.ItemIndex = 1 then begin
  S.SaveToFile(GetCurrentDir + '\Data\List\DomainsDNS-IPv6.ini');
  end;
  except end;
  FreeAndNil(S);
  MessageBox(Form1.Handle,Pchar(Label22.Caption + ' List Saved'),Pchar('Information'),
  MB_ICONINFORMATION + MB_SYSTEMMODAL + MB_SETFOREGROUND + MB_TOPMOST);
  StatusBar1.Panels[7].Text := Label22.Caption + ' List Saved';
end;

procedure TForm1.ScrollBar1Change(Sender: TObject);
begin
  Label26.Caption := 'Ping Timeout (ms) : ' + IntToStr(ScrollBar1.Position);
end;

procedure TForm1.Data1Click(Sender: TObject);
begin
  Data1.Checked := true;
   ListView1.SortType := stData;
end;

function TForm1.DecodeSecToTime(Secs: Cardinal): string;
var
  sec, min, hour, day, temp: Cardinal;
begin
  sec := Secs mod 60;
  temp := (Secs - sec) div 60;
  min := temp mod 60;
  temp := (temp - min) div 60;
  hour := temp mod 24;
  day := (temp - hour) div 24;

  if (day > 0) then
    Result := IntToStr(day) + 'day';
  if (hour > 0) then
    Result := Result + IntToStr(hour) + 'hour';
  if (min > 0) then
    Result := Result + IntToStr(min) + 'min';
  if (sec > 0) then
    Result := Result + IntToStr(sec) + 'sec';
end;

procedure TForm1.DefaultList1Click(Sender: TObject);
var  S, S1 : TStringList; i, j : Integer; LI : TListItem;
begin
  ListView1.Clear;
  S := TStringList.Create;
  S1 := TStringList.Create;
  try
  if ComboBox3.ItemIndex = 0 then begin
  S.LoadFromFile(GetCurrentDir + '\Data\List\Default-IPv4.ini');
  end;

  if ComboBox3.ItemIndex = 1 then begin
  S.LoadFromFile(GetCurrentDir + '\Data\List\Default-IPv6.ini');
  end;
  except end;

  For i:=0 to S.Count-1 do
   begin
   S1.CommaText := S.Strings[i];
   LI := ListView1.Items.Add;
   for j:=0 to S1.Count-1 do if j=0 then LI.Caption := S1.Strings[j] else LI.SubItems.Add(S1.Strings[j]);
   S1.Clear;
  end;
  S1.Free; S.Free;
  StatusBar1.Panels[1].Text := IntToStr(ListView1.Items.Count);
  StatusBar1.Panels[7].Text := 'Reload Default DNS List ' + Label22.Caption;
end;

procedure TForm1.DHCPInfo1Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  Memo2.Clear;
  try
  CaptureConsoleOutput('cmd /c', 'ipconfig/all', Memo2);
  except
  end;
  Screen.Cursor := crDefault;
  StatusBar1.Panels[7].Text := 'Read Systeminfo';
  StatusBar1.SetFocus;
end;

procedure TForm1.edDNSChange(Sender: TObject);
var
  i: integer;
  tempstr: string;
begin
  tempstr := '';
  for i := 1 to Length(edDNS.Text) do
    if edDNS.Text[i] <> ' ' then
      tempstr := tempstr + edDNS.Text[i];
  edDNS.Text := tempstr;
end;

procedure TForm1.edDNSKeyPress(Sender: TObject; var Key: Char);
begin
  //If not (Key in [#46, #48..#57, #8]) then Key := #0;
end;

procedure TForm1.Edit1Change(Sender: TObject);
begin
  if Edit1.Text = '' then Exit;
  if StrToInt(Edit1.Text) > 65535 then Edit1.Text := '65535';
end;

procedure TForm1.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  If not (Key in [#48..#57, #8]) then Key := #0;
end;

procedure TForm1.Edit2Change(Sender: TObject);
begin
  if Edit2.Text = '' then Exit;
  if StrToInt(Edit2.Text) > 256 then Edit2.Text := '256';
end;

procedure TForm1.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
  If not (Key in [#48..#57, #8]) then Key := #0;
end;

procedure TForm1.Edit4Change(Sender: TObject);
begin
  if Edit4.Text = '' then Exit;
  if StrToInt(Edit4.Text) > 99 then Edit4.Text := '99';
end;

procedure TForm1.Edit4KeyPress(Sender: TObject; var Key: Char);
begin
  If not (Key in [#48..#57, #8]) then Key := #0;
end;

procedure TForm1.Edit6KeyPress(Sender: TObject; var Key: Char);
begin
  //If not (Key in [#46, #48..#57, #8]) then Key := #0;
end;

procedure TForm1.EdTimeOutChange(Sender: TObject);
begin
  if EdTimeOut.Text = '' then Exit;
  if StrToInt(EdTimeOut.Text) > 9999 then EdTimeOut.Text := '9999';
end;

procedure TForm1.EdTimeOutKeyPress(Sender: TObject; var Key: Char);
begin
  If not (Key in [#48..#57, #8]) then Key := #0;
end;

procedure TForm1.FlushDNS1Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  disable;
  try
  CaptureConsoleOutput('cmd /c', 'ipconfig/flushdns', Memo2);
  except
  end;
  enable;
  StatusBar1.Panels[7].Text := 'Flush DNS-Servers';
  Screen.Cursor := crDefault;
  StatusBar1.SetFocus;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
var
  S : TStringList;
  i : Integer;
begin
  if CheckBox3.Checked = true then begin
  S := TStringList.Create;
  for i:=0 to ListView1.Items.Count-1 do
  begin
  S.Add(ListView1.Items.Item[i].Caption + ','+ListView1.Items.Item[i].SubItems.CommaText)
  end;
  S.SaveToFile(GetCurrentDir + '\Data\List\DomainsDNS.ini');
  FreeAndNil(S);
  end;

  WriteOptions;
end;

procedure TForm1.FormCreate(Sender: TObject);
var  S, S1 : TStringList; i, j : Integer; LI : TListItem;
begin
  if not FileExists(GetCurrentDir + '\Data\Drivers\icmp_32.dll') then begin
  ShowMessage('Error "icmp_32.dll" not found, check Drivers Folder !');
  Application.Terminate; end;

  if not FileExists(GetCurrentDir + '\Data\Drivers\icmp_64.dll') then begin
  ShowMessage('Error "icmp_64.dll" not found, check Drivers Folder !');
  Application.Terminate; end;

  if not FileExists(GetCurrentDir + '\Data\Drivers\IPHLPAPI32.dll') then begin
  ShowMessage('Error "IPHLPAPI32.dll" not found, check Drivers Folder !');
  Application.Terminate; end;

  if not FileExists(GetCurrentDir + '\Data\Drivers\IPHLPAPI64.dll') then begin
  ShowMessage('Error "IPHLPAPI64.dll" not found, check Drivers Folder !');
  Application.Terminate; end;

  if not FileExists(GetCurrentDir + '\Data\Drivers\psapi_32.dll') then begin
  ShowMessage('Error "psapi_32.dll" not found, check Drivers Folder !');
  Application.Terminate; end;

  if not FileExists(GetCurrentDir + '\Data\Drivers\psapi_64.dll') then begin
  ShowMessage('Error "psapi_64.dll" not found, check Drivers Folder !');
  Application.Terminate; end;

  if not FileExists(GetCurrentDir + '\Data\Drivers\dhcpcsvc_32.dll') then begin
  ShowMessage('Error "dhcpcsvc_32.dll" not found, check Drivers Folder !');
  Application.Terminate; end;

  if not FileExists(GetCurrentDir + '\Data\Drivers\dhcpcsvc_64.dll') then begin
  ShowMessage('Error "dhcpcsvc_64.dll" not found, check Drivers Folder !');
  Application.Terminate; end;

  if not FileExists(GetCurrentDir + '\Data\Drivers\dhcpcsvc6_32.dll') then begin
  ShowMessage('Error "dhcpcsvc6_32.dll" not found, check Drivers Folder !');
  Application.Terminate; end;

  if not FileExists(GetCurrentDir + '\Data\Drivers\dhcpcsvc6_64.dll') then begin
  ShowMessage('Error "dhcpcsvc6_64.dll" not found, check Drivers Folder !');
  Application.Terminate; end;


  GetConnectionNameList(ComboBox2.Items);
  ComboBox2.ItemIndex := 0;

  Panel1.DoubleBuffered := true;
  Panel5.DoubleBuffered := true;
  Panel3.DoubleBuffered := true;

  S := TStringList.Create;
  S1 := TStringList.Create;
  try
  if ComboBox3.ItemIndex = 0 then begin
  S.LoadFromFile(GetCurrentDir + '\Data\List\DomainsDNS-IPv4.ini');
  end;

  if ComboBox3.ItemIndex = 1 then begin
  S.LoadFromFile(GetCurrentDir + '\Data\List\DomainsDNS-IPv6.ini');
  end;
  except
  Exit;
  end;
  For i:=0 to S.Count-1 do
   begin
   S1.CommaText := S.Strings[i];
   LI := ListView1.Items.Add;
   for j:=0 to S1.Count-1 do if j=0 then
   LI.Caption := S1.Strings[j] else
   LI.SubItems.Add(S1.Strings[j]);
   LI.SubItems.Add('-'); LI.SubItems.Add('-');
   S1.Clear;
  end;
  S1.Free; S.Free;

  StatusBar1.Panels[1].Text := IntToStr(ListView1.Items.Count);
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  ReadOptions;
  ScrollBar1.OnChange(sender);
  Button5.Click;
end;

procedure TForm1.BitBtn12Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if ComboBox3.ItemIndex = 0 then begin
  IF MessageDlg('ATTENTION'+#13+
                'This will clear IPv4 IPs from DNS-Server, are you sure ?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes THEN
    BEGIN
  ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ipv4 set dnsservers "Ethernet" source=static address=none'),
              nil, SW_HIDE);
  Beep;
  ShowMessage('DNS-Server IPs deleted');
  StatusBar1.Panels[7].Text := 'DNS-Server IPs deleted';
    END;
  end;

  if ComboBox3.ItemIndex = 1 then begin
  IF MessageDlg('ATTENTION'+#13+
                'To delete the IPv6 write the IP into the Primary box, and click YES!',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes THEN
    BEGIN
    ShellExecute(0, nil, 'cmd.exe',
              Pchar('/c netsh interface ipv6 delete address "Ethernet" ' + edDNS.Text),
              nil, SW_HIDE);
    Beep;
    ShowMessage('DNS-Server IPs deleted');
    StatusBar1.Panels[7].Text := 'DNS-Server IPs deleted';
    END;
  end;
 Screen.Cursor := crDefault;
 BitBtn5.Click;
end;

procedure TForm1.BitBtn2Click(Sender: TObject);
begin
  StatusBar1.SetFocus;
  Label25.Caption := 'off';
  enable;

end;

procedure TForm1.SpeedBatchPrimaryIP1Click(Sender: TObject);
var  i, f : integer;
begin
  if ListView1.Items.Count = 0 then begin
  ShowMessage('No IP found in List!'); Exit; end;

  Label25.Caption := 'on';
  ListView1.SetFocus;
  ListView1.Items[0].Selected := true;
  Screen.Cursor := crHourGlass;
  f := 0;
  StatusBar1.Panels[9].Text := IntToStr(f);
  StatusBar1.Panels[7].Text := 'Speed Test Batch running, please wait..';
  //Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := -1;
  disable;
  Application.ProcessMessages;

  for i := 0 to ListView1.Items.Count -1 do begin
   if Label25.Caption = 'off' then begin
   Screen.Cursor := crDefault;
   StatusBar1.Panels[7].Text := 'Progress abort.';
   Exit;
   end;

   try
    PingSpeed(ListView1.Items[i].SubItems[0], 1, StrToInt(Edit2.Text));
    Sleep(ScrollBar1.Position);

    ListView1.Items[i].Selected := true;
    ListView1.Items[i].MakeVisible(true);


    if StrToInt(label24.Caption) = 0 then begin
      f := f + 1;
      Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 2;
      ListView1.Items[i].SubItems[3] := 'failed.';
      StatusBar1.Panels[9].Text := IntToStr(f);
      end else begin

      if StrToInt(label24.Caption) > 20 then begin
      Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 4;
      ListView1.Items[i].SubItems[2] := Label24.Caption + ' (ms)';
      ListView1.Items[i].SubItems[3] := 'Bad.';
      end;

      if StrToInt(label24.Caption) < 20 then begin
      Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 1;
      ListView1.Items[i].SubItems[2] := Label24.Caption + ' (ms)';
      ListView1.Items[i].SubItems[3] := 'Good.';
      end;

      if StrToInt(label24.Caption) < 10 then begin
      Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 3;
      ListView1.Items[i].SubItems[2] := Label24.Caption + ' (ms)';
      ListView1.Items[i].SubItems[3] := 'Very Good.';
      end;

      if ListView1.Items[i].SubItems[3] = '-' then begin
      f := f + 1;
      Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 2;
      ListView1.Items[i].SubItems[3] := 'Socket Error I/O';
      StatusBar1.Panels[9].Text := IntToStr(f);
      end;
    end;

   except

   end;


  Application.ProcessMessages;
  end;
  StatusBar1.Panels[7].Text := 'Speed Test Batch finish';
  Screen.Cursor := crDefault;
  enable;
  for i := 0 to ListView1.Items.Count - 1 do
    begin
      ListView1.Items[i].Selected := false;
    end;
  Beep;
  ShowMessage('Batch Ping done!');
end;

procedure TForm1.SpeedBatchSecondaryIP1Click(Sender: TObject);
var  i, f : integer;
begin
  if ListView1.Items.Count = 0 then begin
  ShowMessage('No IP found in List!'); Exit; end;

  Label25.Caption := 'on';
  ListView1.SetFocus;
  ListView1.Items[0].Selected := true;
  Screen.Cursor := crHourGlass;
  f := 0;
  StatusBar1.Panels[9].Text := IntToStr(f);
  StatusBar1.Panels[7].Text := 'Speed Test Batch running, please wait..';
  disable;
  Application.ProcessMessages;

  for i := 0 to ListView1.Items.Count -1 do begin
   if Label25.Caption = 'off' then begin
   Screen.Cursor := crDefault;
   StatusBar1.Panels[7].Text := 'Progress abort.';
   Exit;
   end;

    try
    PingSec(ListView1.Items[i].SubItems[0], 1, StrToInt(Edit2.Text));
    Sleep(ScrollBar1.Position);

    ListView1.Items[i].Selected := true;
    ListView1.Items[i].MakeVisible(true);

    if StrToInt(label24.Caption) = 0 then begin
    f := f + 1;
    Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 2;
    ListView1.Items[i].SubItems[3] := 'failed.';
    StatusBar1.Panels[9].Text := IntToStr(f);
    end else begin

    if StrToInt(label24.Caption) > 20 then begin
    Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 4;
    ListView1.Items[i].SubItems[2] := Label24.Caption + ' (ms)';
    ListView1.Items[i].SubItems[3] := 'Bad.';
    end;

    if StrToInt(label24.Caption) < 20 then begin
    Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 1;
    ListView1.Items[i].SubItems[2] := Label24.Caption + ' (ms)';
    ListView1.Items[i].SubItems[3] := 'Good.';
    end;

    if StrToInt(label24.Caption) < 10 then begin
    Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 3;
    ListView1.Items[i].SubItems[2] := Label24.Caption + ' (ms)';
    ListView1.Items[i].SubItems[3] := 'Very Good.';
    end;

    if ListView1.Items[i].SubItems[3] = '-' then begin
    f := f + 1;
    Listview1.Items.Item[ListView1.ItemIndex].ImageIndex := 2;
    ListView1.Items[i].SubItems[3] := 'Socket Error I/O';
    StatusBar1.Panels[9].Text := IntToStr(f);
    end;
    end;

   except
   end;

  Application.ProcessMessages;
  end;
  StatusBar1.Panels[7].Text := 'Speed Test Batch finish';
  Screen.Cursor := crDefault;
  enable;
  for i := 0 to ListView1.Items.Count - 1 do
    begin
      ListView1.Items[i].Selected := false;
    end;
  Beep;
  ShowMessage('Batch Ping done!');
end;

procedure TForm1.SpeedButton1Click(Sender: TObject);
var
  button: TControl;
  lowerLeft: TPoint;
begin
  if Sender is TControl then
  begin
    button := TControl(Sender);
    lowerLeft := Point(0, button.Height);
    lowerLeft := button.ClientToScreen(lowerLeft);
    PopupMenu1.Popup(lowerLeft.X, lowerLeft.Y);
  end;
end;


procedure TForm1.SpeedButton2Click(Sender: TObject);
var
  button: TControl;
  lowerLeft: TPoint;
begin
  if Sender is TControl then
  begin
    button := TControl(Sender);
    lowerLeft := Point(0, button.Height);
    lowerLeft := button.ClientToScreen(lowerLeft);
    PopupMenu2.Popup(lowerLeft.X, lowerLeft.Y);
  end;
end;

procedure TForm1.SpeedTest1Click(Sender: TObject);
begin
  if edDNS.Text = '' then begin
  MessageBox(Form1.Handle,Pchar('Type Primary and Secondary IP'),
  Pchar('Information'),MB_ICONINFORMATION + MB_SYSTEMMODAL + MB_SETFOREGROUND + MB_TOPMOST);
  Exit;
  end;

  Screen.Cursor := crHourGlass;
  disable;
  Memo2.Clear;
  Memo2.Lines.Add('');
  Memo2.Lines.Add('Domain : ' + Edit3.Text);
  Memo2.Lines.Add(#13#10 + 'Speed Test:' + #13#10);

  try
      PingSpeed(edDNS.Text, StrToInt(Edit4.Text), StrToInt(Edit2.Text));
      Memo2.Lines.Add('DNS-Server Primary IP : ' + edDNS.Text + ' = ' +
                      StatusBar1.Panels[3].Text);
      if StrToInt(Label16.Caption) > 20 then begin
      Memo2.Lines.Add('Primary IP Speed Result : Bad.'); end;
      if StrToInt(Label16.Caption) < 20 then begin
      Memo2.Lines.Add('Primary IP Speed Result : Good.'); end;
      if StrToInt(Label16.Caption) < 10 then begin
      Memo2.Lines.Add('Primary IP Speed Result : Very Good.'); end;
      Memo2.Lines.Add(#13#10);
      try
      PingSec(Edit6.Text, StrToInt(Edit4.Text), StrToInt(Edit2.Text));
      Memo2.Lines.Add('DNS-Server Secondary IP : ' + Edit6.Text + ' = ' +
                      StatusBar1.Panels[5].Text);
      if StrToInt(Label17.Caption) > 20 then begin
      Memo2.Lines.Add('Secondary IP Speed Result : Bad.'); end;
      if StrToInt(Label17.Caption) < 20 then begin
      Memo2.Lines.Add('Secondary IP Speed Result : Good.'); end;
      if StrToInt(Label17.Caption) < 10 then begin
      Memo2.Lines.Add('Secondary IP Speed Result : Very Good.'); end;
      except
      on E:Exception do
        ShowMessage('Secondary IP Socket Error I/O ' + E.Message);
    end;
   except
   on E:Exception do
        ShowMessage('Primary IP Socket Error I/O ' + E.Message);
   end;
 Sleep(ScrollBar1.Position);
 enable;
 Beep;
 Screen.Cursor := crDefault;
 StatusBar1.Panels[7].Text := 'Speed Test done';
 StatusBar1.SetFocus;
end;

end.
