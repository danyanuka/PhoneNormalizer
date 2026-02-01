# PhoneNormalizer Apex Class

The PhoneNormalizer Apex class provides a method to standardize phone numbers into a consistent Israeli format. It handles numbers in a variety of formats, including spaces, dashes, country codes, empty strings, or null values. Invalid numbers are skipped and logged , while only valid, normalized numbers are returned.

## Supported Formats

- Mobile numbers (10 digits, starting with `05`) → `05X-XXX-XXXX`
- Landline numbers (9 digits, starting with `0`) → `0X-XXX-XXXX`
- Numbers with country code `972` are converted to the local `0` format
- Ignores null, empty, or whitespace-only strings

## Example Usage

```apex
List<String> rawPhones = new List<String>{
    '058 639 2280', '05-2 111-2233', '+972 58-639 2280',
    '972-3-712-4455', '03-712-4455', '-  ', '', null, '12345'
};

List<String> normalized = PhoneNormalizer.normalize(rawPhones);

System.debug('Normalized phones: ' + normalized);
```
