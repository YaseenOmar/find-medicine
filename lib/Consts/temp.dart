import 'package:find_medicine/enums.dart';

const String testImage =
    "https://imgs.search.brave.com/a4DuDfufcj4sv4guaXoc_cCHjAv5dd_L0u8LktUX0WA/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9jZG4u/dmVjdG9yc3RvY2su/Y29tL2kvcHJldmll/dy0xeC81NS81MS9i/b3R0bGUtcG91cmlu/Zy1tZWRpY2luZS1z/eXJ1cC1pbi1zcG9v/bi12ZWN0b3ItMTU5/NTU1MS5qcGc";
const String doctorImage =
    "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1470&q=80";
const String medecineImage =
    "https://imgs.search.brave.com/uDSH7IeuZNhW49WXiELmdvWxKCGgH2RRMHj6WphWA2o/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly90aHVt/YnMuZHJlYW1zdGlt/ZS5jb20vYi9waWx1/bGVzLWRlLW0lQzMl/QTlkZWNpbmUtODE5/MzUzMzEuanBn";
const String prescriptionImage =
    "https://imgs.search.brave.com/e1-AcL2XpIFTI5URn0KvGPlFIlWddZ_CzlneGt2LMbI/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvMTg0/MTM4MjY4L3Bob3Rv/L29uLXByZXNjcmlw/dGlvbi5qcGc_cz02/MTJ4NjEyJnc9MCZr/PTIwJmM9N1libW9n/OWRNeEhFa0tBaGt3/SDVGckhDZkFMVTZn/QVl0WHpXN1lCSWtv/UT0";
final List<Map<String, dynamic>> medicineTypesDummy = [
  {
    "name": "Capsule",
    "image": "https://imgs.search.brave.com/Ts-y5X2_mfHvcIA4mB3we0zPJwF7IJBkPS06EtmSFlI/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvMTIx/NzM2MTE5Ny9waG90/by9waWxsLWNhcHN1/bGUuanBnP3M9NjEy/eDYxMiZ3PTAmaz0y/MCZjPWk3b3kwaEUw/VTI2UnZXcTVIWW9T/ZFZVZ0FWcmtKbjNV/UzFWMm5tb0piNEU9",
  },

  {
    "name": "Syrup",
    "image": "https://imgs.search.brave.com/a4DuDfufcj4sv4guaXoc_cCHjAv5dd_L0u8LktUX0WA/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9jZG4u/dmVjdG9yc3RvY2su/Y29tL2kvcHJldmll/dy0xeC81NS81MS9i/b3R0bGUtcG91cmlu/Zy1tZWRpY2luZS1z/eXJ1cC1pbi1zcG9v/bi12ZWN0b3ItMTU5/NTU1MS5qcGc",
  },
  {
    "name": "Injection",
    "image": "https://imgs.search.brave.com/P7sTWVPCTX0zH_xTJI-XxUACqymxtXsD2z9Qv69JeDg/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9wbHVz/LnVuc3BsYXNoLmNv/bS9wcmVtaXVtX3Bo/b3RvLTE3NDQ2ODA4/NTg2NjctMGFiZTBj/MTY2MDM3P2ZtPWpw/ZyZxPTYwJnc9MzAw/MCZpeGxpYj1yYi00/LjEuMCZpeGlkPU0z/d3hNakEzZkRCOE1I/eHpaV0Z5WTJoOE5Y/eDhhVzVxWldOMGZH/VnVmREI4ZkRCOGZI/d3c",
  },
  {
    "name": "Drops",
    "image": "https://imgs.search.brave.com/oKhbIY9RYUBBIbiNnaUWaU2NR1IcUFPtkA77wwWEdcU/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9wcmV2/aWV3cy4xMjNyZi5j/b20vaW1hZ2VzL2Ft/cHlhbmcvYW1weWFu/ZzA5MDQvYW1weWFu/ZzA5MDQwMDA1MC80/NzIwMzU3LW1lZGlj/aW5lLWRyb3BzLXBp/cGV0dGUtZm9yLWJh/Ymllcy1hbmQtY2hp/bGRyZW4tb24tYmx1/ZS10b3dlbC5qcGc",
  },
  {
    "name": "Cream",
    "image": "https://imgs.search.brave.com/RFGIkUcE15gL92NRJKSRSl-Ffe0Xb8wraMoKTtxiWvU/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wNjUv/NDA0LzcxMC9zbWFs/bC9oYW5kLWhvbGRp/bmctYmxhbmstdHVi/ZS1wYWNrYWdpbmct/Zm9yLW9pbnRtZW50/LW9yLWNyZWFtLW1v/Y2t1cC1jb25jZXB0/LXNraW5jYXJlLW9y/LXBoYXJtYWNldXRp/Y2FsLWRlc2lnbi1j/b3B5LXNwYWNlLWFu/ZC1pc29sYXRlZC1v/bi13aGl0ZS1iYWNr/Z3JvdW5kLXBob3Rv/LmpwZw",
  },


];


final List<String> medicineImages = [
  "https://images.unsplash.com/photo-1584308666744-24d5c474f2ae",
  "https://imgs.search.brave.com/aaG_VIFo4QgLZezIML9xAXenz2PNFgSCyk0RLOVYySU/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMuc3JwY2RpZ2l0/YWwuY29tL3N0eWxl/cy8xMDM3eGF1dG8v/cHVibGljLzIwMjQt/MDQvNjA4MDM4Lmpw/ZWcud2VicA",
  "https://imgs.search.brave.com/shQaMvb3N3vCud2bbsEum1fr75MRqab5l4zR8Sib2G4/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly93d3cu/YWxqYXplZXJhLm5l/dC93cC1jb250ZW50/L3VwbG9hZHMvMjAx/OC8xMS8wMWY2NjM0/ZC1kMTE1LTRmNTkt/ODdhZS05OTZlYzg0/YjkyNzcuanBlZz9y/ZXNpemU9NzcwLDUx/MyZxdWFsaXR5PTgw",
];

String tempLongString({int length = 30}) {
  String text = '';

  for (int i = 1; i <= length; i++) {
    text += 'TEXT ';
  }
  return text;
}
class Consultation {
  final String doctorName;
  final String doctorSpecialty;
  final String doctorImage;
  final DateTime date;
  final String time;
  final ConsultationStatus status;
  final String? internalStatus; // 'confirmed' or 'pending'

  Consultation({
    required this.doctorName,
    required this.doctorSpecialty,
    required this.doctorImage,
    required this.date,
    required this.time,
    required this.status,
    this.internalStatus,
  });
}
