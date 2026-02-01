public class PhoneNormalizer {

    @AuraEnabled
    public static List<String> normalize(List<String> phoneNumbers) {
        List<String> formattedPhones = new List<String>();
        List<String> skippedInputs = new List<String>();

        if (phoneNumbers == null) {
            return formattedPhones;
        }

        for (String phone : phoneNumbers) {
            String normalized = normalizeSingle(phone);
            if (normalized != null) {
                formattedPhones.add(normalized);
            } else {
                skippedInputs.add(phone);
            }
        }

        if (!skippedInputs.isEmpty()) {
            System.debug('Skipped invalid phone numbers: ' + skippedInputs);
        }

        return formattedPhones;
    }

    private static String normalizeSingle(String phone) {
        if (String.isBlank(phone)) {
            return null;
        }

        // Keep digits only
        String digits = phone.replaceAll('[^0-9]', '');

        // Convert Israel country code 972 to leading 0
        if (digits.startsWith('972')) {
            digits = '0' + digits.substring(3);
        }

        if (digits.length() == 0) {
            return null;
        }

        // Mobile: 10 digits starting with 05
        if (digits.length() == 10 && digits.startsWith('05')) {
            return digits.substring(0, 3) + '-' +
                   digits.substring(3, 6) + '-' +
                   digits.substring(6, 10);

        // Landline: 9 digits starting with 0
        } else if (digits.length() == 9 && digits.startsWith('0')) {
            return digits.substring(0, 2) + '-' +
                   digits.substring(2, 5) + '-' +
                   digits.substring(5, 9);
        }

        // Invalid phone
        return null;
    }
}
