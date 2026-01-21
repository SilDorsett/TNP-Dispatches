import sys
from google.oauth2 import service_account
from googleapiclient.discovery import build

def read_google_sheet(spreadsheet_id, range_name, json_key_file):
   # Authenticate with the Google Sheets API using the service account key file.
   credentials = service_account.Credentials.from_service_account_file(json_key_file)
   service = build('sheets', 'v4', credentials=credentials)
   # Call the Google Sheets API to get the cell values.
   result = service.spreadsheets().values().get(spreadsheetId=spreadsheet_id, range=range_name).execute()
   values = result.get('values', [])
   if not values:
      print('No data found.')
   else:
        row = values[0]  # Only one row is expected
        encoded_row = [cell.replace('\n', '\\n') for cell in row]
        #output = f"{row[0]}\t{row[1]}\t{row[2]}\t{row[3]}"
        output = '\t'.join(encoded_row)
        print(output)

if __name__ == "__main__":
    if len(sys.argv) != 4:
        print("Usage: python script_name.py <spreadsheet_id> <range_name> <json_key_file>")
        sys.exit(1)
    spreadsheet_id = sys.argv[1]
    range_name = sys.argv[2]
    json_key_file = sys.argv[3]
    read_google_sheet(spreadsheet_id, range_name, json_key_file)
