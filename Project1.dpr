program Project1;
{$APPTYPE CONSOLE}
{$R *.res}
uses
  System.SysUtils;

var
  bill, tipAmount, tipPercent, total, perPersonTotal: Real;
  people: Integer;
  sharing: string;
begin
  try
    WriteLn('Tip Calculator for people who cant math (like me)');
    WriteLn('Please enter bill amount so i can do my magic in rands because guess where we are.....');
    ReadLn(bill);
    WriteLn('Enter tip percentage (the minimum is 10% if you are wondering)');
    ReadLn(tipPercent);
    WriteLn('Are you sharing the bill? Enter yes or no');
    ReadLn(sharing);
    if sharing = 'yes' then
    begin
      Write('How many people? ');
      ReadLn(people);
    end
    else if sharing = 'no' then
    begin
      WriteLn('Oh you are a solo diva nice! we will calculate the total for you now');
      people := 1;
    end
    else
    begin
      WriteLn('Please type yes or no!');
    end;
    // Calculate
    tipAmount      := bill * (tipPercent / 100);
    total          := bill + tipAmount;
    perPersonTotal := total / people;
   WriteLn('Results!!!! You made it diva you are such a smart cookie');
   WriteLn('Tip Amount: R', tipamount:0:2);
   WriteLn('Total Amount: R', total:0:2);
   WriteLn('Total Per Person: R', perPersonTotal:0:2);
  except
    on E: Exception do
      WriteLn('Error: ', E.Message);
  end;
  ReadLn;
end.
