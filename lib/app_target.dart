import 'dart:typed_data';

enum _ValidTargets {
//  airtelThanksUpi,
  allBank,
  amazonPay,
//  auPay,
  axisPay,
//  bandhanUpi,
  barodaPay,
  bhim,
  boi,
//  candi,
  cent,
  cointab,
  corp,
  csb,
  cub,
  digibank,
  dcb,
  equitas,
  finoBPay,
  freecharge,
  googlePay,
  hsbcSimplyPay,
  iMobileICICI,
//  indianBankUpi,
  indusPay,
//  jetPay,
  kbl,
  khaaliJeb,
  kotak,
//  kvbUpay,
//  lvbUpaay,
  maha,
  miPayGlobal,
  miPayXiaomi,
  mobikwik,
  navi,
  orientalPay,
  paytm,
  paywiz,
  payZapp,
  phonePe,
  pnb,
  psb,
  rblPay,
  realmePaySa,
  sbiPay,
//  syndUpi,
  trueCaller,
//  ucoUpi,
//  ultraCash,
  unitedPay,
  vijaya,
  yesPay,
}

/// This is the model class of apps returned by [getAllApps()].
/// This class contains some predefined package names of apps.
class AppTarget {
  // --------------------------Start of pre-defined Apps-------------------------------
//  /// Airtel Thanks(Airtel): com.myairtelapp
//  static AppTarget airtelThanksUpi = AppTarget._fromEnum(_ValidTargets.airtelThanksUpi);

  /// BHIM ALLBANK: com.lcode.allahabadupi
  static AppTarget allBank = AppTarget._fromEnum(_ValidTargets.allBank);

  /// Amazon(Amazon Mobile LLC): in.amazon.mShop.android.shopping
  static AppTarget amazonPay = AppTarget._fromEnum(_ValidTargets.amazonPay);

//  /// BHIM AUPay(AU Small Finance Bank Limited): com.aubank.aupay.bhimupi
//  static AppTarget auPay = AppTarget._fromEnum(_ValidTargets.auPay);

  /// BHIM Axis Pay(Axis Bank Ltd.): com.upi.axispay
  static AppTarget axisPay = AppTarget._fromEnum(_ValidTargets.axisPay);

//  /// BHIM Bandhan(Bandhan Bank Limited): com.fisglobal.bandhanupi.app
//  static AppTarget bandhanUpi = AppTarget._fromEnum(_ValidTargets.bandhanUpi);

  /// BHIM Baroda Pay(Bank of Baroda): com.bankofbaroda.upi
  static AppTarget barodaPay = AppTarget._fromEnum(_ValidTargets.barodaPay);

  /// BHIM(National Payments Corporation of India): in.org.npci.upiapp
  static AppTarget bhim = AppTarget._fromEnum(_ValidTargets.bhim);

  /// BHIM BOI(Bank of India Official): com.infra.boiupi
  static AppTarget boi = AppTarget._fromEnum(_ValidTargets.boi);

//  /// CANDI-Mobile Banking App!(CANARA BANK): com.canarabank.mobility
//  static AppTarget candi = AppTarget._fromEnum(_ValidTargets.candi);

  /// BHIM Cent(CENTRAL BANK OF INDIA): com.infrasofttech.centralbankupi
  static AppTarget cent = AppTarget._fromEnum(_ValidTargets.cent);

  /// Cointab: in.cointab.app
  static AppTarget cointab = AppTarget._fromEnum(_ValidTargets.cointab);

  /// BHIM CORP(Corporation Bank): com.lcode.corpupi
  static AppTarget corp = AppTarget._fromEnum(_ValidTargets.corp);

  /// BHIM CSB(CSB Bank Ltd): com.lcode.csbupi
  static AppTarget csb = AppTarget._fromEnum(_ValidTargets.csb);

  ///BHIM CUB(CITY UNION BANK LTD): com.cub.wallet.gui
  static AppTarget cub = AppTarget._fromEnum(_ValidTargets.cub);

  ///digibank(DBS Bank India): com.dbs.in.digitalbank
  static AppTarget digibank = AppTarget._fromEnum(_ValidTargets.digibank);

  /// BHIM DCB Bank(DCB Bank): com.olive.dcb.upi
  static AppTarget dcb = AppTarget._fromEnum(_ValidTargets.dcb);

  /// BHIM Equitas(Equitas Small Finance Bank Ltd): com.equitasbank.upi
  static AppTarget equitas = AppTarget._fromEnum(_ValidTargets.equitas);

  /// Fino BPay(Fino Payments Bank): com.finopaytech.bpayfino
  static AppTarget finoBPay = AppTarget._fromEnum(_ValidTargets.finoBPay);

  /// Freecharge: com.freecharge.android
  static AppTarget freecharge = AppTarget._fromEnum(_ValidTargets.freecharge);

  /// Google Pay(GoogleLLC): com.google.android.apps.nbu.paisa.user
  static AppTarget googlePay = AppTarget._fromEnum(_ValidTargets.googlePay);

  /// HSBC Simply Pay(HSBC India): com.mgs.hsbcupi
  static AppTarget hsbcSimplyPay = AppTarget._fromEnum(_ValidTargets.hsbcSimplyPay);

  /// iMobile(ICICI Bank Ltd.): com.csam.icici.bank.imobile
  static AppTarget iMobileICICI = AppTarget._fromEnum(_ValidTargets.iMobileICICI);

//  /// BHIM IndianBank(Indian Bank): com.infrasofttech.indianbankupi
//  static AppTarget indianBankUpi = AppTarget._fromEnum(_ValidTargets.indianBankUpi);

  /// BHIM IndusPay(IndusInd Bank Ltd.): com.mgs.induspsp
  static AppTarget indusPay = AppTarget._fromEnum(_ValidTargets.indusPay);

//  /// BHIM JetPay(JSBL, PUNE): com.finacus.jetpay
//  static AppTarget jetPay = AppTarget._fromEnum(_ValidTargets.jetPay);

//  /// BHIM KBL(KARNATAKA BANK): com.lcode.smartz
//  static AppTarget kbl = AppTarget._fromEnum(_ValidTargets.kbl);

  /// KhaaliJeb: com.khaalijeb.inkdrops
  static AppTarget khaaliJeb = AppTarget._fromEnum(_ValidTargets.khaaliJeb);

  /// Kotak - 811 & Mobile Banking(Kotak Mahindra Bank Ltd): com.msf.kbank.mobile
  static AppTarget kotak = AppTarget._fromEnum(_ValidTargets.kotak);

//  /// BHIM KVB Upay(The Karur Vysya Bank Ltd.): com.mycompany.kvb
//  static AppTarget kvbUpay = AppTarget._fromEnum(_ValidTargets.kvbUpay);

//  /// BHIM LVB UPAAY(LAKSHMI VILAS BANK): com.lvbank.upaay
//  static AppTarget lvbUpaay = AppTarget._fromEnum(_ValidTargets.lvbUpaay);

  /// BHIM Maha(Bank of Maharashtra): com.infrasofttech.mahaupi
  static AppTarget maha = AppTarget._fromEnum(_ValidTargets.maha);

  /// Mi Pay(Non Xiaomi devices): com.mipay.in.wallet (From Play Store)
  static AppTarget miPayGlobal = AppTarget._fromEnum(_ValidTargets.miPayGlobal);

  /// Mi Pay(Only Xiaomi devices): com.mipay.wallet.in (From Get Apps)
  static AppTarget miPayXiaomi = AppTarget._fromEnum(_ValidTargets.miPayXiaomi);

  /// Mobikwik: com.mobikwik_new
  static AppTarget mobikwik = AppTarget._fromEnum(_ValidTargets.mobikwik);

  /// Navi(Navi Limited): com.naviapp
  static AppTarget navi = AppTarget._fromEnum(_ValidTargets.navi);

  /// BHIM Oriental Pay(Oriental Bank of Commerce): com.mgs.obcbank
  static AppTarget orientalPay = AppTarget._fromEnum(_ValidTargets.orientalPay);

  /// Paytm(Paytm-One97 Communications Ltd.): net.one97.paytm
  static AppTarget paytm = AppTarget._fromEnum(_ValidTargets.paytm);

  ///BHIM PayWiz(IDBI BANK): com.idbibank.paywiz
  static AppTarget paywiz = AppTarget._fromEnum(_ValidTargets.paywiz);

  ///PayZapp(HDFC Bank Ltd.): com.enstage.wibmo.hdfc
  static AppTarget payZapp = AppTarget._fromEnum(_ValidTargets.payZapp);

  /// PhonePe: com.phonepe.app
  static AppTarget phonePe = AppTarget._fromEnum(_ValidTargets.phonePe);

  ///BHIM PNB(PNB): com.fss.pnbpsp
  static AppTarget pnb = AppTarget._fromEnum(_ValidTargets.pnb);

  /// BHIM PSB(PUNJAB & SIND BANK): com.mobileware.upipsb
  static AppTarget psb = AppTarget._fromEnum(_ValidTargets.psb);

  /// BHIM RBL Pay(RBL Bank Ltd.): com.rblbank.upi
  static AppTarget rblPay = AppTarget._fromEnum(_ValidTargets.rblPay);

  /// realme PaySa(M-Kash India Financial Solutions Private Limited): com.realmepay.payments
  static AppTarget realmePaySa = AppTarget._fromEnum(_ValidTargets.realmePaySa);

  /// BHIM SBI Pay(State Bank of India): com.sbi.upi
  static AppTarget sbiPay = AppTarget._fromEnum(_ValidTargets.sbiPay);

//  /// BHIM SyndUPI(Syndicate Bank): com.fisglobal.syndicateupi.app
//  static AppTarget syndUpi = AppTarget._fromEnum(_ValidTargets.syndUpi);

  /// Truecaller(True Software Scandinavia AB): com.truecaller
  static AppTarget trueCaller = AppTarget._fromEnum(_ValidTargets.trueCaller);

//  /// BHIM UCO(UCO BANK): com.lcode.ucoupi
//  static AppTarget ucoUpi = AppTarget._fromEnum(_ValidTargets.ucoUpi);

//  /// UltraCash: com.ultracash.payment.customer
//  static AppTarget ultraCash = AppTarget._fromEnum(_ValidTargets.ultraCash);

  ///BHIM United Pay(United Bank of India): com.fss.unbipsp
  static AppTarget unitedPay = AppTarget._fromEnum(_ValidTargets.unitedPay);

  /// BHIM VIJAYA App(Vijaya Bank): com.fss.vijayapsp
  static AppTarget vijaya = AppTarget._fromEnum(_ValidTargets.vijaya);

  /// BHIM YES PAY(Yes Bank Limited): com.YesBank
  static AppTarget yesPay = AppTarget._fromEnum(_ValidTargets.yesPay);
  // ---------------------------End of pre-defined Apps---------------------------------

  /// app is the package name of the app. Pass this in [app] argument of [startAction]
  late String packageName;

  /// This is the app name for display purpose
  late String name;

  /// This is the icon of the app. Pass it in [Image.memory()] to display the icon.
  late Uint8List icon;

  // Default constructor
  AppTarget(appName, package) {
    packageName = package;
    name = appName;
  }

  // Constructor for enum
  AppTarget._fromEnum(_ValidTargets app) {
    this.packageName = _getPackageName(app);
    this.name = _getName(app);
  }

  // Constructor for apps returned by PackageManager containing App Icon
  AppTarget.fromMap(Map<String, dynamic> m) {
    packageName = m['packageName'];
    name = m['name'];
    icon = m['icon'];
  }

  String _getName(_ValidTargets app) {
    switch (app) {
//      case _ValidTargets.airtelThanksUpi:
//        return 'Airtel Thanks';
      case _ValidTargets.allBank:
        return 'ALLBANK';
      case _ValidTargets.amazonPay:
        return 'Amazon Pay';
//      case _ValidTargets.auPay:
//        return 'AUPay';
      case _ValidTargets.axisPay:
        return 'Axis Pay';
//      case _ValidTargets.bandhanUpi:
//        return 'Bandhan UPI';
      case _ValidTargets.barodaPay:
        return 'Baroda Pay';
      case _ValidTargets.bhim:
        return 'BHIM';
      case _ValidTargets.boi:
        return 'BOI UPI';
//      case _ValidTargets.candi:
//        return 'CANDI';
      case _ValidTargets.cent:
        return 'Cent UPI';
      case _ValidTargets.cointab:
        return 'Cointab';
      case _ValidTargets.corp:
        return 'CORP UPI';
      case _ValidTargets.csb:
        return 'CSB UPI';
      case _ValidTargets.cub:
        return "CUB UPI";
      case _ValidTargets.digibank:
        return "Digibank UPI";
      case _ValidTargets.dcb:
        return 'DCB UPI';
      case _ValidTargets.equitas:
        return "Equitas UPI";
      case _ValidTargets.finoBPay:
        return 'Fino BPay';
      case _ValidTargets.freecharge:
        return 'Freecharge';
      case _ValidTargets.googlePay:
        return "Google Pay";
      case _ValidTargets.hsbcSimplyPay:
        return 'HSBC Simply Pay';
      case _ValidTargets.iMobileICICI:
        return 'iMobile by ICICI';
//      case _ValidTargets.indianBankUpi:
//        return 'IndianBank UPI';
      case _ValidTargets.indusPay:
        return 'IndusPay';
//      case _ValidTargets.jetPay:
//        return 'JetPay';
      case _ValidTargets.kbl:
        return 'KBL UPI';
      case _ValidTargets.khaaliJeb:
        return 'KhaaliJeb';
      case _ValidTargets.kotak:
        return "Kotak UPI";
//      case _ValidTargets.kvbUpay:
//        return 'KVB Upay';
//      case _ValidTargets.lvbUpaay:
//        return 'LVB Upaay';
      case _ValidTargets.maha:
        return 'MahaUPI';
      case _ValidTargets.miPayGlobal:
      case _ValidTargets.miPayXiaomi:
        return 'MiPay';
      case _ValidTargets.mobikwik:
        return 'Mobikwik';
      case _ValidTargets.navi:
        return 'Navi';
      case _ValidTargets.orientalPay:
        return 'Oriental Pay';
      case _ValidTargets.paytm:
        return 'Paytm';
      case _ValidTargets.paywiz:
        return 'Paywiz';
      case _ValidTargets.payZapp:
        return "PayZapp";
      case _ValidTargets.phonePe:
        return 'PhonePe';
      case _ValidTargets.pnb:
        return "PNB UPI";
      case _ValidTargets.psb:
        return 'PSB';
      case _ValidTargets.rblPay:
        return 'RBL Pay';
      case _ValidTargets.realmePaySa:
        return "Realme PaySa";
      case _ValidTargets.sbiPay:
        return 'SBI Pay';
//      case _ValidTargets.syndUpi:
//        return 'SyndUPI';
      case _ValidTargets.trueCaller:
        return 'Truecaller';
//      case _ValidTargets.ucoUpi:
//        return 'UCO UPI';
//      case _ValidTargets.ultraCash:
//        return 'UltraCash';
      case _ValidTargets.unitedPay:
        return "United UPI Pay";
      case _ValidTargets.vijaya:
        return 'Vijaya UPI';
      case _ValidTargets.yesPay:
        return 'Yes Pay';
      default:
        return "Unknown";
    }
  }

  String _getPackageName(_ValidTargets app) {
    switch (app) {
//      case _ValidTargets.airtelThanksUpi:
//        return 'com.myairtelapp';
      case _ValidTargets.allBank:
        return 'com.lcode.allahabadupi';
      case _ValidTargets.amazonPay:
        return 'in.amazon.mShop.android.shopping';
//      case _ValidTargets.auPay:
//        return 'com.aubank.aupay.bhimupi';
      case _ValidTargets.axisPay:
        return 'com.upi.axispay';
//      case _ValidTargets.bandhanUpi:
//        return 'com.fisglobal.bandhanupi.app';
      case _ValidTargets.barodaPay:
        return 'com.bankofbaroda.upi';
      case _ValidTargets.bhim:
        return 'in.org.npci.upiapp';
      case _ValidTargets.boi:
        return 'com.infra.boiupi';
//      case _ValidTargets.candi:
//        return 'com.canarabank.mobility';
      case _ValidTargets.cent:
        return 'com.infrasofttech.centralbankupi';
      case _ValidTargets.cointab:
        return 'in.cointab.app';
      case _ValidTargets.corp:
        return 'com.lcode.corpupi';
      case _ValidTargets.csb:
        return 'com.lcode.csbupi';
      case _ValidTargets.cub:
        return "com.cub.wallet.gui";
      case _ValidTargets.digibank:
        return "com.dbs.in.digitalbank";
      case _ValidTargets.dcb:
        return 'com.olive.dcb.upi';
      case _ValidTargets.equitas:
        return "com.equitasbank.upi";
      case _ValidTargets.finoBPay:
        return 'com.finopaytech.bpayfino';
      case _ValidTargets.freecharge:
        return 'com.freecharge.android';
      case _ValidTargets.googlePay:
        return "com.google.android.apps.nbu.paisa.user";
      case _ValidTargets.hsbcSimplyPay:
        return 'com.mgs.hsbcupi';
      case _ValidTargets.iMobileICICI:
        return 'com.csam.icici.bank.imobile';
//      case _ValidTargets.indianBankUpi:
//        return 'com.infrasofttech.indianbankupi';
      case _ValidTargets.indusPay:
        return 'com.mgs.induspsp';
//      case _ValidTargets.jetPay:
//        return 'com.finacus.jetpay';
      case _ValidTargets.kbl:
        return 'com.lcode.smartz';
      case _ValidTargets.khaaliJeb:
        return 'com.khaalijeb.inkdrops';
      case _ValidTargets.kotak:
        return "com.msf.kbank.mobile";
//      case _ValidTargets.kvbUpay:
//        return 'com.mycompany.kvb';
//      case _ValidTargets.lvbUpaay:
//        return 'com.lvbank.upaay';
      case _ValidTargets.maha:
        return 'com.infrasofttech.mahaupi';
      case _ValidTargets.miPayGlobal:
        return 'com.mipay.in.wallet';
      case _ValidTargets.miPayXiaomi:
        return 'com.mipay.wallet.in';
      case _ValidTargets.mobikwik:
        return 'com.mobikwik_new';
      case _ValidTargets.navi:
        return 'com.naviapp';
      case _ValidTargets.orientalPay:
        return 'com.mgs.obcbank';
      case _ValidTargets.paytm:
        return 'net.one97.paytm';
      case _ValidTargets.paywiz:
        return 'com.idbibank.paywiz';
      case _ValidTargets.payZapp:
        return "com.enstage.wibmo.hdfc";
      case _ValidTargets.phonePe:
        return 'com.phonepe.app';
      case _ValidTargets.pnb:
        return "com.fss.pnbpsp";
      case _ValidTargets.psb:
        return 'com.mobileware.upipsb';
      case _ValidTargets.rblPay:
        return 'com.rblbank.upi';
      case _ValidTargets.realmePaySa:
        return "com.realmepay.payments";
      case _ValidTargets.sbiPay:
        return 'com.sbi.upi';
//      case _ValidTargets.syndUpi:
//        return 'com.fisglobal.syndicateupi.app';
      case _ValidTargets.trueCaller:
        return 'com.truecaller';
//      case _ValidTargets.ucoUpi:
//        return 'com.lcode.ucoupi';
//      case _ValidTargets.ultraCash:
//        return 'com.ultracash.payment.customer';
      case _ValidTargets.unitedPay:
        return "com.fss.unbipsp";
      case _ValidTargets.vijaya:
        return 'com.fss.vijayapsp';
      case _ValidTargets.yesPay:
        return 'com.YesBank';
      default:
        return 'unknown';
    }
  }
}
