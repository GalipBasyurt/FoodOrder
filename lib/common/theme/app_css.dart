import 'package:food_order/common/extension/text_style_extensions.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../config.dart';

part 'scale.dart';

class AppCss {
  //foodOrder app
  static TextStyle metropolis = TextStyle(
    fontFamily: 'Metropolis',
    letterSpacing: 0,
    height: 1,
  );

  //ecommerce app && pet theme && salon theme
  static TextStyle lato = TextStyle(
    fontFamily: GoogleFonts.lato().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  //chatting theme
  static TextStyle manrope = TextStyle(
    fontFamily: GoogleFonts.manrope().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  //Grocery theme && hotelbooking theme
  static TextStyle mulish = TextStyle(
    fontFamily: GoogleFonts.mulish().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  //fitness theme && cab booking theme && Learning theme  && movie theme
  static TextStyle outfit = TextStyle(
    fontFamily: GoogleFonts.outfit().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  //Blog theme
  static TextStyle mukta = TextStyle(
    fontFamily: GoogleFonts.mukta().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  //plant theme
  static TextStyle nunito = TextStyle(
    fontFamily: GoogleFonts.nunito().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  //furniture theme && jewellery theme
  static TextStyle poppins = TextStyle(
    fontFamily: GoogleFonts.poppins().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  static TextStyle mina = TextStyle(
    fontFamily: GoogleFonts.mina().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  static TextStyle bricolageGrotesque = TextStyle(
    fontFamily: GoogleFonts.bricolageGrotesque().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  static TextStyle roboto = TextStyle(
    fontFamily: GoogleFonts.roboto().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  static TextStyle publicSans = TextStyle(
    fontFamily: GoogleFonts.publicSans().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  static TextStyle montserrat = TextStyle(
    fontFamily: GoogleFonts.montserrat().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  static TextStyle inter = TextStyle(
    fontFamily: GoogleFonts.inter().fontFamily,
    letterSpacing: 0,
    height: 1,
  );
  static TextStyle ubuntu = TextStyle(
    fontFamily: GoogleFonts.ubuntu().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  static TextStyle plusJakartaSans = TextStyle(
    fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
    letterSpacing: 0,
    height: 1,
  );
  static TextStyle sofia = TextStyle(
    fontFamily: GoogleFonts.sofiaSans().fontFamily,
    letterSpacing: 0,
    height: 1,
  );
  static TextStyle dmSans = TextStyle(
    fontFamily: GoogleFonts.dmSans().fontFamily,
    letterSpacing: 0,
    height: 1,
  );
  static TextStyle kalam = TextStyle(
    fontFamily: GoogleFonts.kalam().fontFamily,
    letterSpacing: 0,
    height: 1,
  );

  static TextStyle gtWalsheimPro = TextStyle(
    fontFamily: 'GT Walsheim Pro',
    letterSpacing: 0,
    height: 1,
  );
  static TextStyle brHendrix = TextStyle(
    fontFamily: 'BR Hendrix',
    letterSpacing: 0,
    height: 1,
  );

  static TextStyle mulishDownload = TextStyle(
    fontFamily: 'Mulish',
    letterSpacing: 0,
    height: 1,
  );
  static TextStyle ubuntuDownload = TextStyle(
    fontFamily: 'Ubuntu',
    letterSpacing: 0,
    height: 1,
  );

  //Text Style metrophobic extra bold 800
  static TextStyle get manropeExtraLightBold22 =>
      manrope.extraThickBold.size(FontSizes.f22);

  //Text Style metrophobic extra bold
  static TextStyle get metrophobicExtraBold65 =>
      metropolis.extraThickBold.size(FontSizes.f65);

  //Text Style metrophobic bold black 900
  static TextStyle get metrophobicblack18 =>
      metropolis.black.size(FontSizes.f18);

  //Text Style mulish extra bold 800
  static TextStyle get mulishExtraBold22 =>
      mulish.extraBold.size(FontSizes.f22);

  static TextStyle get mulishExtraBold20 =>
      mulish.extraBold.size(FontSizes.f20);

  static TextStyle get mulishExtraBold18 =>
      mulish.extraBold.size(FontSizes.f18);

  static TextStyle get mulishExtraBold14 =>
      mulish.extraBold.size(FontSizes.f14);

  static TextStyle get mulishDownloadExtraBold20 =>
      mulishDownload.extraBold.size(FontSizes.f20);

  static TextStyle get mulishDownloadExtraBold22 =>
      mulishDownload.extraBold.size(FontSizes.f22);

  //Text Style metrophobic extra bold 800
  static TextStyle get metrophobicExtraBold22 =>
      metropolis.extraBold.size(FontSizes.f22);

  static TextStyle get metrophobicExtraBold14 =>
      metropolis.extraBold.size(FontSizes.f14);

  static TextStyle get metrophobicExtraBold17 =>
      metropolis.extraBold.size(FontSizes.f17);

  //Text Style lato extra bold 800
  static TextStyle get latoExtraBold12 => lato.extraBold.size(FontSizes.f12);

  //Text Style mulish extra bold 800
  static TextStyle get manropeExtraBold22 =>
      manrope.extraBold.size(FontSizes.f22);

  //Text Style outfit extra bold 800
  static TextStyle get outfitExtraBold20 =>
      outfit.extraBold.size(FontSizes.f20);

  //Text Style nunito extra bold 800
  static TextStyle get nunitoExtraBold24 =>
      nunito.extraBold.size(FontSizes.f24);

  static TextStyle get nunitoExtraBold22 =>
      nunito.extraBold.size(FontSizes.f22);

  static TextStyle get nunitoExtraBold21 =>
      nunito.extraBold.size(FontSizes.f21);

  static TextStyle get nunitoExtraBold20 =>
      nunito.extraBold.size(FontSizes.f20);

  static TextStyle get nunitoExtraThickBold20 =>
      nunito.extraThickBold.size(FontSizes.f20);

  //Text Style semi metrophobic bold 700
  static TextStyle get metrophobicBold50 => metropolis.bold.size(FontSizes.f50);

  static TextStyle get metrophobicBold35 => metropolis.bold.size(FontSizes.f35);

  static TextStyle get metrophobicBold30 => metropolis.bold.size(FontSizes.f30);

  static TextStyle get metrophobicBold24 => metropolis.bold.size(FontSizes.f24);

  static TextStyle get metrophobicBold20 => metropolis.bold.size(FontSizes.f20);

  static TextStyle get metrophobicBold18 => metropolis.bold.size(FontSizes.f18);

  static TextStyle get metrophobicBold16 => metropolis.bold.size(FontSizes.f16);

  static TextStyle get metrophobicBold17 => metropolis.bold.size(FontSizes.f17);

  static TextStyle get metrophobicBold14 => metropolis.bold.size(FontSizes.f14);

  static TextStyle get metrophobicBold12 => metropolis.bold.size(FontSizes.f12);

  static TextStyle get metrophobicBold10 => metropolis.bold.size(FontSizes.f10);

  //Text Style semi lato bold 700
  static TextStyle get latoBold28 => lato.bold.size(FontSizes.f28);

  static TextStyle get latoBold24 => lato.bold.size(FontSizes.f24);

  static TextStyle get latoBold22 => lato.bold.size(FontSizes.f22);

  static TextStyle get latoBold20 => lato.bold.size(FontSizes.f20);

  static TextStyle get latoBold18 => lato.bold.size(FontSizes.f18);

  static TextStyle get latoBold16 => lato.bold.size(FontSizes.f16);

  static TextStyle get latoBold15 => lato.bold.size(FontSizes.f15);

  static TextStyle get latoBold14 => lato.bold.size(FontSizes.f14);

  static TextStyle get latoBold13 => lato.bold.size(FontSizes.f13);

  static TextStyle get latoBold10 => lato.bold.size(FontSizes.f10);

  //Text Style semi manrope bold 700
  static TextStyle get manropeBold22 => manrope.bold.size(FontSizes.f22);

  static TextStyle get manropeBold18 => manrope.bold.size(FontSizes.f18);

  static TextStyle get manropeBold16 => manrope.bold.size(FontSizes.f16);

  static TextStyle get manropeBold12 => manrope.bold.size(FontSizes.f12);

  //Text Style semi mukta bold 700
  static TextStyle get muktaBold24 => mukta.bold.size(FontSizes.f24);

  static TextStyle get muktaBold18 => mukta.bold.size(FontSizes.f18);

  //Text Style semi outfit bold 700
  static TextStyle get outfitBold16 => outfit.bold.size(FontSizes.f16);

  static TextStyle get outfitBold11 => outfit.bold.size(FontSizes.f11);

  //Text Style semi poppins bold 700
  static TextStyle get poppinsBold16 => poppins.bold.size(FontSizes.f16);

  static TextStyle get poppinsBold14 => poppins.bold.size(FontSizes.f14);

  //Text Style semi nunito bold 700
  static TextStyle get nunitoBold22 => nunito.bold.size(FontSizes.f22);

  static TextStyle get nunitoBold20 => nunito.bold.size(FontSizes.f20);

  static TextStyle get nunitoBold18 => nunito.bold.size(FontSizes.f18);

  static TextStyle get nunitoBold16 => nunito.bold.size(FontSizes.f16);

  static TextStyle get nunitoBold15 => nunito.bold.size(FontSizes.f15);

  static TextStyle get nunitoBold14 => nunito.bold.size(FontSizes.f14);

  static TextStyle get nunitoBold13 => nunito.bold.size(FontSizes.f13);

  static TextStyle get nunitoBold12 => nunito.bold.size(FontSizes.f12);

  //Text Style semi mulish bold 700
  static TextStyle get mulishBold22 => mulish.bold.size(FontSizes.f22);

  static TextStyle get mulishBold20 => mulish.bold.size(FontSizes.f20);

  static TextStyle get mulishBold18 => mulish.bold.size(FontSizes.f18);

  static TextStyle get mulishBold17 => mulish.bold.size(FontSizes.f17);

  static TextStyle get mulishBold16 => mulish.bold.size(FontSizes.f16);

  static TextStyle get mulishBold14 => mulish.bold.size(FontSizes.f14);

  static TextStyle get mulishBold15 => mulish.bold.size(FontSizes.f15);

  static TextStyle get mulishBold13 => mulish.bold.size(FontSizes.f13);

  static TextStyle get mulishBold12 => mulish.bold.size(FontSizes.f12);

  //Text Style semi plusJakartaSans bold 700
  static TextStyle get plusJakartaSansBold18 =>
      plusJakartaSans.bold.size(FontSizes.f18);

  //600
  static TextStyle get metrophobicSemiBold24 =>
      metropolis.semiBold.size(FontSizes.f24);

  static TextStyle get metrophobicSemiBold22 =>
      metropolis.semiBold.size(FontSizes.f22);

  static TextStyle get metrophobicSemiBold20 =>
      metropolis.semiBold.size(FontSizes.f20);

  static TextStyle get metrophobicSemiBold19 =>
      metropolis.semiBold.size(FontSizes.f19);

  static TextStyle get metrophobicSemiBold18 =>
      metropolis.semiBold.size(FontSizes.f18);

  static TextStyle get metrophobicSemiBold16 =>
      metropolis.semiBold.size(FontSizes.f16);

  static TextStyle get metrophobicSemiBold17 =>
      metropolis.semiBold.size(FontSizes.f17);

  static TextStyle get metrophobicSemiBold15 =>
      metropolis.semiBold.size(FontSizes.f15);

  static TextStyle get metrophobicSemiBold14 =>
      metropolis.semiBold.size(FontSizes.f14);

  static TextStyle get metrophobicSemiBold13 =>
      metropolis.semiBold.size(FontSizes.f13);

  static TextStyle get metrophobicSemiBold12 =>
      metropolis.semiBold.size(FontSizes.f12);

  static TextStyle get metrophobicSemiBold10 =>
      metropolis.semiBold.size(FontSizes.f10);

  static TextStyle get metrophobicSemiBold40 =>
      metropolis.semiBold.size(FontSizes.f40);

  //Text Style semi manrope semibold 600
  static TextStyle get manropeSemiBold20 =>
      manrope.semiBold.size(FontSizes.f20);

  static TextStyle get manropeSemiBold18 =>
      manrope.semiBold.size(FontSizes.f18);

  static TextStyle get manropeSemiBold16 =>
      manrope.semiBold.size(FontSizes.f16);

  static TextStyle get manropeSemiBold15 =>
      manrope.semiBold.size(FontSizes.f15);

  static TextStyle get manropeSemiBold14 =>
      manrope.semiBold.size(FontSizes.f14);

  //Text Style semi plusJakartaSans semi bold 600
  static TextStyle get plusJakartaSansSemiBold7 =>
      plusJakartaSans.semiBold.size(FontSizes.f7);

  //Text Style semi sofia semibold 600
  static TextStyle get sofiaSemiBold12 => sofia.semiBold.size(FontSizes.f12);

  //Text Style semi lato semibold 600
  static TextStyle get latoSemiBold22 => lato.semiBold.size(FontSizes.f22);

  static TextStyle get latoSemiBold18 => lato.semiBold.size(FontSizes.f18);

  static TextStyle get latoSemiBold16 => lato.semiBold.size(FontSizes.f16);

  static TextStyle get latoSemiBold15 => lato.semiBold.size(FontSizes.f15);

  static TextStyle get latoSemiBold14 => lato.semiBold.size(FontSizes.f14);

  static TextStyle get latoSemiBold13 => lato.semiBold.size(FontSizes.f13);

  static TextStyle get latoSemiBold12 => lato.semiBold.size(FontSizes.f12);

  //Text Style semi mulish semibold 600
  static TextStyle get mulishSemiBold18 => mulish.semiBold.size(FontSizes.f18);

  static TextStyle get mulishSemiBold17 => mulish.semiBold.size(FontSizes.f17);

  static TextStyle get mulishSemiBold16 => mulish.semiBold.size(FontSizes.f16);

  static TextStyle get mulishSemiBold14 => mulish.semiBold.size(FontSizes.f14);

  static TextStyle get mulishSemiBold13 => mulish.semiBold.size(FontSizes.f13);

  static TextStyle get mulishSemiBold12 => mulish.semiBold.size(FontSizes.f12);

  static TextStyle get mulishSemiBold10 => mulish.semiBold.size(FontSizes.f10);

  //Text Style poppins SemiBold 600
  static TextStyle get poppinsSemiBold26 =>
      poppins.semiBold.size(FontSizes.f26);

  static TextStyle get poppinsSemiBold22 =>
      poppins.semiBold.size(FontSizes.f22);

  static TextStyle get poppinsSemiBold20 =>
      poppins.semiBold.size(FontSizes.f20);

  static TextStyle get poppinsSemiBold18 =>
      poppins.semiBold.size(FontSizes.f18);

  static TextStyle get poppinsSemiBold17 =>
      poppins.semiBold.size(FontSizes.f17);

  static TextStyle get poppinsSemiBold16 =>
      poppins.semiBold.size(FontSizes.f16);

  static TextStyle get poppinsSemiBold14 =>
      poppins.semiBold.size(FontSizes.f14);

  static TextStyle get poppinsSemiBold13 =>
      poppins.semiBold.size(FontSizes.f13);

  static TextStyle get poppinsSemiBold12 =>
      poppins.semiBold.size(FontSizes.f12);

  static TextStyle get poppinsSemiBold15 =>
      poppins.semiBold.size(FontSizes.f15);

  //Text Style semi montserrat semibold 600
  static TextStyle get montserratSemiBold18 =>
      montserrat.semiBold.size(FontSizes.f18);

  static TextStyle get montserratSemiBold16 =>
      montserrat.semiBold.size(FontSizes.f16);

  static TextStyle get montserratSemiBold15 =>
      montserrat.semiBold.size(FontSizes.f15);

  static TextStyle get montserratSemiBold12 =>
      montserrat.semiBold.size(FontSizes.f12);

  //Text Style inter semibold 500
  static TextStyle get interSemibold14 => inter.semiBold.size(FontSizes.f14);

  static TextStyle get interSemibold12 => inter.semiBold.size(FontSizes.f12);

  static TextStyle get interSemibold16 => inter.semiBold.size(FontSizes.f16);

  //Text Style semi outfit semibold 600
  static TextStyle get outfitSemiBold26 => outfit.semiBold.size(FontSizes.f26);

  static TextStyle get outfitSemiBold22 => outfit.semiBold.size(FontSizes.f22);

  static TextStyle get outfitSemiBold20 => outfit.semiBold.size(FontSizes.f20);

  static TextStyle get outfitSemiBold18 => outfit.semiBold.size(FontSizes.f18);

  static TextStyle get outfitSemiBold17 => outfit.semiBold.size(FontSizes.f17);

  static TextStyle get outfitSemiBold16 => outfit.semiBold.size(FontSizes.f16);

  static TextStyle get outfitSemiBold14 => outfit.semiBold.size(FontSizes.f14);

  static TextStyle get outfitSemiBold15 => outfit.semiBold.size(FontSizes.f15);

  static TextStyle get outfitSemiBold13 => outfit.semiBold.size(FontSizes.f13);

  static TextStyle get outfitSemiBold12 => outfit.semiBold.size(FontSizes.f12);

  static TextStyle get outfitSemiBold11 => outfit.semiBold.size(FontSizes.f11);

  //Text Style semi nunito semibold 600
  static TextStyle get nunitoSemiBold18 => nunito.semiBold.size(FontSizes.f18);

  static TextStyle get nunitoSemiBold16 => nunito.semiBold.size(FontSizes.f16);

  static TextStyle get nunitoSemiBold14 => nunito.semiBold.size(FontSizes.f14);

  static TextStyle get nunitoSemiBold13 => nunito.semiBold.size(FontSizes.f13);

  static TextStyle get nunitoSemiBold12 => nunito.semiBold.size(FontSizes.f12);

  static TextStyle get nunitoSemiBold10 => nunito.semiBold.size(FontSizes.f10);

  //Text Style semi mukta semibold 600
  static TextStyle get muktaSemiBold26 => mukta.semiBold.size(FontSizes.f26);

  static TextStyle get muktaSemiBold20 => mukta.semiBold.size(FontSizes.f20);

  static TextStyle get muktaSemiBold18 => mukta.semiBold.size(FontSizes.f18);

  static TextStyle get muktaSemiBold17 => mukta.semiBold.size(FontSizes.f17);

  static TextStyle get muktaSemiBold16 => mukta.semiBold.size(FontSizes.f16);

  static TextStyle get muktaSemiBold15 => mukta.semiBold.size(FontSizes.f15);

  static TextStyle get muktaSemiBold14 => mukta.semiBold.size(FontSizes.f14);

  //Text Style publicSans semi bold 600
  static TextStyle get publicSansSemiBold14 =>
      publicSans.semiBold.size(FontSizes.f14);

  static TextStyle get publicSansSemiBold13 =>
      publicSans.semiBold.size(FontSizes.f13);

  //Text Style metrophobic medium 500
  static TextStyle get metrophobicMedium28 =>
      metropolis.medium.size(FontSizes.f28);

  static TextStyle get metrophobicMedium22 =>
      metropolis.medium.size(FontSizes.f22);

  static TextStyle get metrophobicMedium20 =>
      metropolis.medium.size(FontSizes.f20);

  static TextStyle get metrophobicMedium18 =>
      metropolis.medium.size(FontSizes.f18);

  static TextStyle get metrophobicMedium16 =>
      metropolis.medium.size(FontSizes.f16);

  static TextStyle get metrophobicMedium14 =>
      metropolis.medium.size(FontSizes.f14);

  static TextStyle get metrophobicMedium15 =>
      metropolis.medium.size(FontSizes.f15);

  static TextStyle get metrophobicMedium12 =>
      metropolis.medium.size(FontSizes.f12);

  static TextStyle get metrophobicMedium13 =>
      metropolis.medium.size(FontSizes.f13);

  static TextStyle get metrophobicMedium10 =>
      metropolis.medium.size(FontSizes.f10);

  static TextStyle get metrophobicMedium9 =>
      metropolis.medium.size(FontSizes.f10);

  //Text Style Montserrat medium 500
  static TextStyle get montserratMedium16 =>
      montserrat.medium.size(FontSizes.f16);

  static TextStyle get montserratMedium15 =>
      montserrat.medium.size(FontSizes.f15);

  static TextStyle get montserratMedium14 =>
      montserrat.medium.size(FontSizes.f14);

  static TextStyle get montserratMedium12 =>
      montserrat.medium.size(FontSizes.f12);

  //Text Style bricolageGrotesque medium 500
  static TextStyle get bricolageGrotesqueMedium23 =>
      bricolageGrotesque.medium.size(FontSizes.f23);

  //Text Style dmSans medium 500
  static TextStyle get dmSansMedium14 => dmSans.medium.size(FontSizes.f14);

  //Text Style ubuntu medium 500
  static TextStyle get ubuntuDownloadDMedium22 =>
      ubuntuDownload.medium.size(FontSizes.f22);

  //Text Style mulish medium 500
  static TextStyle get mulishMedium16 => mulish.medium.size(FontSizes.f16);

  static TextStyle get mulishMedium15 => mulish.medium.size(FontSizes.f15);

  static TextStyle get mulishMedium14 => mulish.medium.size(FontSizes.f14);

  static TextStyle get mulishMedium13 => mulish.medium.size(FontSizes.f13);

  static TextStyle get mulishMedium12 => mulish.medium.size(FontSizes.f12);

  //Text Style poppins medium 500
  static TextStyle get poppinsMedium25 => poppins.medium.size(FontSizes.f25);

  static TextStyle get poppinsMedium18 => poppins.medium.size(FontSizes.f18);

  static TextStyle get poppinsMedium16 => poppins.medium.size(FontSizes.f16);

  static TextStyle get poppinsMedium14 => poppins.medium.size(FontSizes.f14);

  static TextStyle get poppinsMedium13 => poppins.medium.size(FontSizes.f13);

  static TextStyle get poppinsMedium12 => poppins.medium.size(FontSizes.f12);

  static TextStyle get poppinsMedium10 => poppins.medium.size(FontSizes.f10);

  //Text Style mukta medium 500
  static TextStyle get muktaMedium18 => mukta.medium.size(FontSizes.f18);

  static TextStyle get muktaMedium17 => mukta.medium.size(FontSizes.f17);

  static TextStyle get muktaMedium16 => mukta.medium.size(FontSizes.f16);

  static TextStyle get muktaMedium15 => mukta.medium.size(FontSizes.f15);

  static TextStyle get muktaMedium14 => mukta.medium.size(FontSizes.f14);

  static TextStyle get muktaMedium12 => mukta.medium.size(FontSizes.f12);

  static TextStyle get muktaMedium11 => mukta.medium.size(FontSizes.f11);

  //Text Style lato medium 500
  static TextStyle get latoMedium18 => lato.medium.size(FontSizes.f18);

  static TextStyle get latoMedium16 => lato.medium.size(FontSizes.f16);

  static TextStyle get latoMedium15 => lato.medium.size(FontSizes.f15);

  static TextStyle get latoMedium14 => lato.medium.size(FontSizes.f14);

  static TextStyle get latoMedium13 => lato.medium.size(FontSizes.f13);

  static TextStyle get latoMedium12 => lato.medium.size(FontSizes.f12);

  //Text Style nunito medium 500
  static TextStyle get nunitoMedium26 => nunito.medium.size(FontSizes.f26);

  static TextStyle get nunitoMedium22 => nunito.medium.size(FontSizes.f22);

  static TextStyle get nunitoMedium20 => nunito.medium.size(FontSizes.f20);

  static TextStyle get nunitoMedium18 => nunito.medium.size(FontSizes.f18);

  static TextStyle get nunitoMedium16 => nunito.medium.size(FontSizes.f16);

  static TextStyle get nunitoMedium15 => nunito.medium.size(FontSizes.f15);

  static TextStyle get nunitoMedium14 => nunito.medium.size(FontSizes.f14);

  static TextStyle get nunitoMedium12 => nunito.medium.size(FontSizes.f12);

  //Text Style manrope medium 500
  static TextStyle get manropeMedium20 => manrope.medium.size(FontSizes.f20);

  static TextStyle get manropeMedium18 => manrope.medium.size(FontSizes.f18);

  static TextStyle get manropeMedium16 => manrope.medium.size(FontSizes.f16);

  static TextStyle get manropeMedium14 => manrope.medium.size(FontSizes.f14);

  static TextStyle get manropeMedium13 => manrope.medium.size(FontSizes.f13);

  static TextStyle get manropeMedium12 => manrope.medium.size(FontSizes.f12);

  //Text Style outfit medium 500
  static TextStyle get outfitMedium30 => outfit.medium.size(FontSizes.f30);

  static TextStyle get outfitMedium23 => outfit.medium.size(FontSizes.f23);

  static TextStyle get outfitMedium20 => outfit.medium.size(FontSizes.f20);

  static TextStyle get outfitMedium18 => outfit.medium.size(FontSizes.f18);

  static TextStyle get outfitMedium17 => outfit.medium.size(FontSizes.f17);

  static TextStyle get outfitMedium16 => outfit.medium.size(FontSizes.f16);

  static TextStyle get outfitMedium14 => outfit.medium.size(FontSizes.f14);

  static TextStyle get outfitMedium13 => outfit.medium.size(FontSizes.f13);

  static TextStyle get outfitMedium12 => outfit.medium.size(FontSizes.f12);

  static TextStyle get outfitMedium11 => outfit.medium.size(FontSizes.f11);

  static TextStyle get outfitMedium10 => outfit.medium.size(FontSizes.f10);

  //Text Style inter medium 500
  static TextStyle get interMedium18 => inter.medium.size(FontSizes.f18);

  static TextStyle get interMedium16 => inter.medium.size(FontSizes.f16);

  static TextStyle get interMedium15 => inter.medium.size(FontSizes.f15);

  static TextStyle get interMedium14 => inter.medium.size(FontSizes.f14);

  static TextStyle get interMedium12 => inter.medium.size(FontSizes.f12);

  //Text Style gtWalsheimPro medium 500
  static TextStyle get gtWalsheimProMedium16 =>
      gtWalsheimPro.medium.size(FontSizes.f16);

  //Text Style roboto medium 500
  static TextStyle get robotoMedium12 => roboto.medium.size(FontSizes.f12);

  static TextStyle get metrophobicRegular20 =>
      metropolis.regular.size(FontSizes.f20);

  static TextStyle get metrophobicRegular18 =>
      metropolis.regular.size(FontSizes.f18);

  static TextStyle get metrophobicRegular45 =>
      metropolis.regular.size(FontSizes.f45);

  static TextStyle get metrophobicRegular16 =>
      metropolis.regular.size(FontSizes.f16);

  static TextStyle get metrophobicRegular15 =>
      metropolis.regular.size(FontSizes.f15);

  static TextStyle get metrophobicRegular14 =>
      metropolis.regular.size(FontSizes.f14);

  static TextStyle get metrophobicRegular13 =>
      metropolis.regular.size(FontSizes.f13);

  static TextStyle get metrophobicRegular12 =>
      metropolis.regular.size(FontSizes.f12);

  static TextStyle get metrophobicRegular11 =>
      metropolis.regular.size(FontSizes.f11);

  static TextStyle get metrophobicRegular10 =>
      metropolis.regular.size(FontSizes.f10);

  //Text Style dmSans medium 400
  static TextStyle get dmSansRegular12 => dmSans.regular.size(FontSizes.f12);

  //Text Style kalam medium 400
  static TextStyle get kalamRegular22 => kalam.regular.size(FontSizes.f22);

  //Text Style inter inter 400
  static TextStyle get interRegular16 => inter.regular.size(FontSizes.f16);

  static TextStyle get interRegular14 => inter.regular.size(FontSizes.f14);

  //Text Style metrophobic regular 400
  static TextStyle get robotoRegular18 => roboto.regular.size(FontSizes.f18);

  static TextStyle get robotoRegular14 => roboto.regular.size(FontSizes.f14);

  //Text Style plusJakartaSans regular 400
  static TextStyle get plusJakartaSansRegular14 =>
      plusJakartaSans.regular.size(FontSizes.f14);

  //Text Style lato regular 400
  static TextStyle get latoRegular20 => lato.regular.size(FontSizes.f20);

  static TextStyle get latoRegular19 => lato.regular.size(FontSizes.f19);

  static TextStyle get latoRegular18 => lato.regular.size(FontSizes.f18);

  static TextStyle get latoRegular16 => lato.regular.size(FontSizes.f16);

  static TextStyle get latoRegular15 => lato.regular.size(FontSizes.f15);

  static TextStyle get latoRegular14 => lato.regular.size(FontSizes.f14);

  static TextStyle get latoRegular13 => lato.regular.size(FontSizes.f13);

  static TextStyle get latoRegular12 => lato.regular.size(FontSizes.f12);

  static TextStyle get latoRegular11 => lato.regular.size(FontSizes.f11);

  static TextStyle get latoRegular8 => lato.regular.size(FontSizes.f8);

  //Text Style manrope regular 400
  static TextStyle get manropeRegular16 => manrope.regular.size(FontSizes.f16);

  static TextStyle get manropeRegular14 => manrope.regular.size(FontSizes.f14);

  static TextStyle get manropeRegular12 => manrope.regular.size(FontSizes.f12);

  //Text Style mukta regular 400
  static TextStyle get muktaRegular16 => mukta.regular.size(FontSizes.f16);

  static TextStyle get muktaRegular15 => mukta.regular.size(FontSizes.f15);

  static TextStyle get muktaRegular14 => mukta.regular.size(FontSizes.f14);

  static TextStyle get muktaRegular13 => mukta.regular.size(FontSizes.f13);

  static TextStyle get muktaRegular12 => mukta.regular.size(FontSizes.f12);

  //Text Style nunito regular 400
  static TextStyle get nunitoRegular20 => nunito.regular.size(FontSizes.f20);

  static TextStyle get nunitoRegular16 => nunito.regular.size(FontSizes.f16);

  static TextStyle get nunitoRegular15 => nunito.regular.size(FontSizes.f15);

  static TextStyle get nunitoRegular14 => nunito.regular.size(FontSizes.f14);

  static TextStyle get nunitoRegular13 => nunito.regular.size(FontSizes.f13);

  static TextStyle get nunitoRegular12 => nunito.regular.size(FontSizes.f12);

  //Text Style brHendrix regular 400
  static TextStyle get brHendrixRegular18 =>
      brHendrix.regular.size(FontSizes.f18);

  static TextStyle get brHendrixRegular16 =>
      brHendrix.regular.size(FontSizes.f16);

  //Text Style gtWalsheimPro regular 400
  static TextStyle get gtWalsheimProRegular14 =>
      gtWalsheimPro.regular.size(FontSizes.f14);

  static TextStyle get gtWalsheimProRegular16 =>
      gtWalsheimPro.regular.size(FontSizes.f16);

  //Text Style poppins regular 400
  static TextStyle get poppinsRegular18 => poppins.regular.size(FontSizes.f18);

  static TextStyle get poppinsRegular16 => poppins.regular.size(FontSizes.f16);

  static TextStyle get poppinsRegular15 => poppins.regular.size(FontSizes.f15);

  static TextStyle get poppinsRegular14 => poppins.regular.size(FontSizes.f14);

  static TextStyle get poppinsRegular13 => poppins.regular.size(FontSizes.f13);

  static TextStyle get poppinsRegular12 => poppins.regular.size(FontSizes.f12);

  //Text Style outfit regular 400
  static TextStyle get outfitRegular36 => outfit.regular.size(FontSizes.f36);

  static TextStyle get outfitRegular30 => outfit.regular.size(FontSizes.f30);

  //static TextStyle get outfitRegular29 => outfit.regular.size(FontSizes.f29);
  static TextStyle get outfitRegular28 => outfit.regular.size(FontSizes.f28);

  static TextStyle get outfitRegular26 => outfit.regular.size(FontSizes.f26);

  static TextStyle get outfitRegular20 => outfit.regular.size(FontSizes.f20);

  static TextStyle get outfitRegular18 => outfit.regular.size(FontSizes.f18);

  static TextStyle get outfitRegular17 => outfit.regular.size(FontSizes.f17);

  static TextStyle get outfitRegular16 => outfit.regular.size(FontSizes.f16);

  static TextStyle get outfitRegular14 => outfit.regular.size(FontSizes.f14);

  static TextStyle get outfitRegular13 => outfit.regular.size(FontSizes.f13);

  static TextStyle get outfitRegular12 => outfit.regular.size(FontSizes.f12);

  static TextStyle get outfitRegular11 => outfit.regular.size(FontSizes.f11);

  static TextStyle get outfitRegular10 => outfit.regular.size(FontSizes.f10);

  static TextStyle get outfitRegular8 => outfit.regular.size(FontSizes.f8);

  //Text Style publicSans regular 400
  static TextStyle get publicSansRegular14 =>
      publicSans.regular.size(FontSizes.f14);

  static TextStyle get publicSansRegular12 =>
      publicSans.regular.size(FontSizes.f12);

  //Text Style mulish regular 400
  static TextStyle get mulishRegular18 => mulish.regular.size(FontSizes.f18);

  static TextStyle get mulishRegular16 => mulish.regular.size(FontSizes.f16);

  static TextStyle get mulishRegular15 => mulish.regular.size(FontSizes.f15);

  static TextStyle get mulishRegular14 => mulish.regular.size(FontSizes.f14);

  static TextStyle get mulishRegular13 => mulish.regular.size(FontSizes.f13);

  static TextStyle get mulishRegular12 => mulish.regular.size(FontSizes.f12);

  static TextStyle get mulishRegular10 => mulish.regular.size(FontSizes.f10);

  //Text Style lato regular 400
  static TextStyle get montserratRegular18 =>
      montserrat.regular.size(FontSizes.f18);

  static TextStyle get montserratRegular15 =>
      montserrat.regular.size(FontSizes.f15);

  static TextStyle get montserratRegular14 =>
      montserrat.regular.size(FontSizes.f14);

  static TextStyle get montserratRegular12 =>
      montserrat.regular.size(FontSizes.f12);

  //300
  static TextStyle get metrophobicLight15 =>
      metropolis.light.size(FontSizes.f15);

  static TextStyle get metrophobicLight16 =>
      metropolis.light.size(FontSizes.f16);

  static TextStyle get metrophobicLight14 =>
      metropolis.light.size(FontSizes.f14);

  static TextStyle get metrophobicLight13 =>
      metropolis.light.size(FontSizes.f13);

  static TextStyle get metrophobicLight12 =>
      metropolis.light.size(FontSizes.f12);

  static TextStyle get metrophobicLight11 =>
      metropolis.light.size(FontSizes.f11);

  //Text Style mulish light 300
  static TextStyle get mulishLight13 => mulish.light.size(FontSizes.f13);

  //200
  static TextStyle get metrophobicExtraLight14 =>
      metropolis.extraLight.size(FontSizes.f14);

  static TextStyle get metrophobicExtraLight12 =>
      metropolis.extraLight.size(FontSizes.f12);

  static TextStyle get metrophobicExtraLight11 =>
      metropolis.extraLight.size(FontSizes.f11);

  //mina font
  static TextStyle get minaBold10 => metropolis.bold.size(FontSizes.f10);

  //Text Style outfit regular 300
  static TextStyle get outfitLight18 => outfit.light3.size(FontSizes.f18);

  static TextStyle get outfitLight16 => outfit.light3.size(FontSizes.f16);

  static TextStyle get outfitLight15 => outfit.light3.size(FontSizes.f15);

  static TextStyle get outfitLight14 => outfit.light3.size(FontSizes.f14);

  static TextStyle get outfitLight13 => outfit.light3.size(FontSizes.f13);

  static TextStyle get outfitLight12 => outfit.light3.size(FontSizes.f12);

  //Text Style lato regular 300
  static TextStyle get latoLight14 => lato.light3.size(FontSizes.f14);

  //Text Style poppins regular 300
  static TextStyle get poppinsLight12 => poppins.light3.size(FontSizes.f12);

  //Text Style mukta regular 300
  static TextStyle get muktaLight16 => mukta.light3.size(FontSizes.f16);

  static TextStyle get muktaLight14 => mukta.light3.size(FontSizes.f14);

  static TextStyle get muktaLight13 => mukta.light3.size(FontSizes.f13);

  static TextStyle get muktaLight12 => mukta.light3.size(FontSizes.f12);
}
