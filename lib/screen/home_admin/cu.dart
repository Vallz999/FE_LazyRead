import 'package:flutter/material.dart';
import '../../services/bacaan_service.dart';
import '../../models/bacaan_model.dart';
import 'admin_home_page.dart';

class FormBacaanPage extends StatefulWidget {
  final BacaanModel? book;
  const FormBacaanPage({super.key, this.book});

  @override
  State<FormBacaanPage> createState() => _FormBacaanPageState();
}

class _FormBacaanPageState extends State<FormBacaanPage> {
  final _formKey = GlobalKey<FormState>();

  // --- CONTROLLER ---
  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _penerbitController = TextEditingController();
  final _tahunController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _coverController = TextEditingController();
  final _sumberController = TextEditingController();

  String _kategori = 'EBOOK';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.book != null) {
      _judulController.text = widget.book!.judul;
      _penulisController.text = widget.book!.penulis;
      _penerbitController.text = widget.book!.penerbit;
      _tahunController.text = widget.book!.tahunTerbit.toString();
      _deskripsiController.text = widget.book!.deskripsi;
      _coverController.text = widget.book!.cover ?? "";
      _sumberController.text = widget.book!.sumber;

      String katRaw = widget.book!.kategori.toUpperCase();
      if (katRaw == 'EBOOK' || katRaw == 'KOMIK') {
        _kategori = katRaw;
      }
    }
  }

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _penerbitController.dispose();
    _tahunController.dispose();
    _deskripsiController.dispose();
    _coverController.dispose();
    _sumberController.dispose();
    super.dispose();
  }

  void _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      Map<String, dynamic> data = {
        'judul': _judulController.text.trim(),
        'penulis': _penulisController.text.trim(),
        'penerbit': _penerbitController.text.trim(),
        'tahun_terbit': int.tryParse(_tahunController.text) ?? 0,
        'deskripsi': _deskripsiController.text.trim(),
        'cover': _coverController.text.trim(),
        'kategori': _kategori,
        'sumber': _sumberController.text.trim(),
      };

      bool success = widget.book == null 
          ? await BacaanService.create(data) 
          : await BacaanService.update(widget.book!.bacaanId, data);

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Data Berhasil Disimpan"), backgroundColor: Colors.green),
          );
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const AdminPage()), (route) => false);
        } else {
          setState(() => _isLoading = false);
        }
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isEdit = widget.book != null;
    const Color mainBg = Color(0xFF1D213F); 
    const Color cardBg = Color(0xFF2D325A); 
    const Color accentColor = Color(0xFFFFA771); 

    return Scaffold(
      backgroundColor: mainBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Text(
                          isEdit ? "Update Data" : "Tambah Data Baru",
                          style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 35),

                        InteractiveField(label: "Judul", controller: _judulController),
                        InteractiveField(label: "Penulis", controller: _penulisController),
                        InteractiveField(label: "Penerbit", controller: _penerbitController),
                        InteractiveField(label: "Tahun Terbit", controller: _tahunController, keyboardType: TextInputType.number),
                        InteractiveField(label: "Deskripsi", controller: _deskripsiController, maxLines: 4),
                        InteractiveField(label: "Link Cover", controller: _coverController),
                        InteractiveField(label: "Link Sumber", controller: _sumberController),
                        
                        _buildDropdownField("Kategori"),

                        const SizedBox(height: 30),

                        // Tombol Simpan
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _handleSubmit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accentColor,
                              foregroundColor: mainBg,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            ),
                            child: _isLoading 
                              ? const SizedBox(height: 25, width: 25, child: CircularProgressIndicator(strokeWidth: 3, color: mainBg))
                              : Text(isEdit ? "SIMPAN PERUBAHAN" : "TAMBAHKAN SEKARANG", 
                                  style: const TextStyle(fontWeight: FontWeight.w800)),
                          ),
                        ),

                        // Tombol Batal (Hanya muncul saat Mode Update/Edit)
                        if (isEdit) ...[
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: accentColor, width: 2),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                              ),
                              child: const Text(
                                "BATAL", 
                                style: TextStyle(color: accentColor, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField(String label) {
    const Color accentColor = Color(0xFFFFA771);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 5,
              decoration: const BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(15), bottomLeft: Radius.circular(15)),
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF4A527A).withOpacity(0.3),
                  borderRadius: const BorderRadius.only(topRight: Radius.circular(15), bottomRight: Radius.circular(15)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _kategori,
                    dropdownColor: const Color(0xFF2D325A),
                    icon: const Icon(Icons.arrow_drop_down, color: accentColor),
                    isExpanded: true,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    items: ['EBOOK', 'KOMIK'].map((v) => DropdownMenuItem(
                      value: v, 
                      child: Text(v == 'EBOOK' ? "E-Book" : "Komik")
                    )).toList(),
                    onChanged: (val) => setState(() => _kategori = val!),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InteractiveField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final int maxLines;
  final TextInputType? keyboardType;

  const InteractiveField({
    super.key, 
    required this.label, 
    required this.controller, 
    this.maxLines = 1, 
    this.keyboardType
  });

  @override
  State<InteractiveField> createState() => _InteractiveFieldState();
}

class _InteractiveFieldState extends State<InteractiveField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color accentColor = Color(0xFFFFA771);

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: _isFocused ? 0 : 5,
              decoration: const BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(15), bottomLeft: Radius.circular(15)),
              ),
            ),
            Expanded(
              child: TextFormField(
                controller: widget.controller,
                focusNode: _focusNode,
                maxLines: widget.maxLines,
                keyboardType: widget.keyboardType,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  labelText: widget.label,
                  labelStyle: const TextStyle(color: Colors.white30),
                  floatingLabelStyle: const TextStyle(color: accentColor, fontWeight: FontWeight.bold),
                  filled: true,
                  fillColor: const Color(0xFF4A527A).withOpacity(0.3),
                  alignLabelWithHint: true,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: _isFocused ? const Radius.circular(15) : Radius.zero,
                      bottomLeft: _isFocused ? const Radius.circular(15) : Radius.zero,
                      topRight: const Radius.circular(15),
                      bottomRight: const Radius.circular(15),
                    ),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: accentColor, width: 2),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                ),
                validator: (val) => val == null || val.isEmpty ? "Wajib diisi" : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}