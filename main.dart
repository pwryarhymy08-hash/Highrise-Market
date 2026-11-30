import 'package:flutter/material.dart';

void main() => runApp(const HighriseMarketApp());

class HighriseMarketApp extends StatelessWidget {
  const HighriseMarketApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Highrise Market', debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff6750a4)), useMaterial3: true),
    home: const MarketHome(),
  );
}

class MarketHome extends StatefulWidget { const MarketHome({super.key}); @override State<MarketHome> createState()=>_MarketHomeState(); }
class _MarketHomeState extends State<MarketHome> {
  int tab=0; final search=TextEditingController();
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Highrise Market',style: TextStyle(fontWeight: FontWeight.bold)), actions:[IconButton(onPressed:()=>showAboutDialog(context:context,applicationName:'Highrise Market',applicationVersion:'0.1.0',children:[const Text('نسخه آزمایشی رابط برنامه. امکانات آنلاین هنوز به سرویس واقعی متصل نشده‌اند.')]),icon:const Icon(Icons.info_outline))]),
      body: tab==0 ? ListView(padding:const EdgeInsets.all(16),children:[
        Text('بازار هایرایز',style:Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight:FontWeight.bold)), const SizedBox(height:6), const Text('خرید، فروش و تبادل آیتم‌ها'), const SizedBox(height:16),
        TextField(controller:search,decoration:InputDecoration(hintText:'جستجوی آگهی...',prefixIcon:const Icon(Icons.search),border:OutlineInputBorder(borderRadius:BorderRadius.circular(16)))), const SizedBox(height:18),
        Wrap(spacing:8,children:['همه','گلد','آیتم','آواتار','Land'].map((x)=>Chip(label:Text(x))).toList()), const SizedBox(height:20),
        Card(child:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Icon(Icons.storefront,size:44),const SizedBox(height:10),const Text('بازار آنلاین Highrise Market',style:TextStyle(fontWeight:FontWeight.bold,fontSize:18)),const SizedBox(height:8),const Text('این نسخه، اسکلت اولیه اپ است. برای آگهی‌ها، حساب‌ها، چت و معاملات باید سرویس آنلاین و قوانین امنیتی تنظیم شوند.'),const SizedBox(height:12),FilledButton(onPressed:()=>setState(()=>tab=2),child:const Text('درخواست خرید گلد'))]))),
        const SizedBox(height:12), const Card(child:ListTile(leading:Icon(Icons.cloud_outlined),title:Text('نیازمند اتصال آنلاین'),subtitle:Text('Firebase یا سرویس بک‌اند پس از راه‌اندازی')),),
      ]) : tab==1 ? const Center(child:Text('ورود و ثبت‌نام در مرحله بعد به سرویس آنلاین متصل می‌شود.')) : tab==2 ? const Center(child:Text('فرم درخواست گلد در نسخه بعدی فعال می‌شود.')) : const Center(child:Text('پروفایل در نسخه بعدی')),
      bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),destinations:const[NavigationDestination(icon:Icon(Icons.store),label:'بازار'),NavigationDestination(icon:Icon(Icons.login),label:'ورود'),NavigationDestination(icon:Icon(Icons.monetization_on),label:'گلد'),NavigationDestination(icon:Icon(Icons.person),label:'پروفایل')]),
    );
  }
}
