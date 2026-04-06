import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../providers/current_resume_provider.dart';

class PdfGenerator {
  static Future<void> generateAndDownloadPdf(CurrentResumeProviderState resume) async {
    final pdf = pw.Document();
    final p = resume.profile.isNotEmpty ? resume.profile.first : null;

    final regularFont = await PdfGoogleFonts.robotoRegular();
    final boldFont = await PdfGoogleFonts.robotoBold();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        theme: pw.ThemeData.withFont(
          base: regularFont,
          bold: boldFont,
        ),
        build: (pw.Context context) {
          return [
          if (p != null) ...[
          pw.Center(
          child: pw.Column(
          children: [
          pw.Text(
          p.name ?? '',
          style: pw.TextStyle(fontSize: 28, fontWeight: pw.FontWeight.bold),
          ),
                    if ((p.jobTitle ?? '').isNotEmpty)
                      pw.Text(
                        p.jobTitle!,
                        style: const pw.TextStyle(fontSize: 18),
                      ),
                    pw.SizedBox(height: 8),
                    pw.Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      alignment: pw.WrapAlignment.center,
                      children: [
                        if ((p.email ?? '').isNotEmpty) pw.Text(p.email!),
                        if ((p.phone ?? '').isNotEmpty) pw.Text(p.phone!),
                        if ((p.address ?? '').isNotEmpty) pw.Text(p.address!),
                        if ((p.linkedin ?? '').isNotEmpty) pw.Text(p.linkedin!),
                        if ((p.github ?? '').isNotEmpty) pw.Text(p.github!),
                      ],
                    ),
                  ],
                ),
              ),
              pw.Divider(height: 32),
            ],

            if (resume.summary.isNotEmpty) ...[
              _sectionTitle('Professional Summary'),
              ...resume.summary.map((s) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 12),
                child: pw.Text(s.summary ?? ''),
              )),
            ],

            if (resume.skills.isNotEmpty) ...[
              _sectionTitle('Skills'),
              pw.Wrap(
                spacing: 8,
                runSpacing: 8,
                children: resume.skills.map((s) => pw.Container(
                  padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.grey200,
                    borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
                  ),
                  child: pw.Text(s.skill ?? ''),
                )).toList(),
              ),
              pw.SizedBox(height: 16),
            ],

            if (resume.experience.isNotEmpty) ...[
              _sectionTitle('Experience'),
              ...resume.experience.map((e) => _resumeBlock(
                title: e.jobTitle,
                subtitle: e.companyName,
                trailing: '${e.startDate ?? ''} - ${e.endDate ?? ''}',
                description: e.description,
              )),
            ],

            if (resume.projects.isNotEmpty) ...[
              _sectionTitle('Projects'),
              ...resume.projects.map((proj) => _resumeBlock(
                title: proj.title,
                subtitle: proj.link,
                trailing: '${proj.startDate ?? ''} - ${proj.endDate ?? ''}',
                description: proj.description,
              )),
            ],

            if (resume.education.isNotEmpty) ...[
              _sectionTitle('Education'),
              ...resume.education.map((e) => _resumeBlock(
                title: e.degree,
                subtitle: e.institution,
                trailing: '${e.startDate ?? ''} - ${e.endDate ?? ''}',
                description: e.grade,
              )),
            ],

            if (resume.certifications.isNotEmpty) ...[
              _sectionTitle('Certifications'),
              ...resume.certifications.map((c) => _resumeBlock(
                title: c.title,
                subtitle: c.issuingOrganisation,
                trailing: c.date,
                description: c.description,
              )),
            ],

            if (resume.language.isNotEmpty) ...[
              _sectionTitle('Languages'),
              pw.Wrap(
                spacing: 8,
                runSpacing: 8,
                children: resume.language.map((l) => pw.Container(
                  padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.grey200,
                    borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
                  ),
                  child: pw.Text(l.language ?? ''),
                )).toList(),
              ),
            ],
          ];
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: p?.name != null ? '${p!.name}_Resume.pdf' : 'Resume.pdf',
    );
  }

  static pw.Widget _sectionTitle(String title) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8, top: 16),
      child: pw.Text(
        title,
        style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: PdfColors.blueGrey800),
      ),
    );
  }

  static pw.Widget _resumeBlock({
    String? title,
    String? subtitle,
    String? trailing,
    String? description,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  title ?? '',
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14),
                ),
              ),
              if ((trailing ?? '').isNotEmpty)
                pw.Text(trailing!, style: const pw.TextStyle(color: PdfColors.grey700)),
            ],
          ),
          if ((subtitle ?? '').isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 2, bottom: 4),
              child: pw.Text(subtitle!, style: const pw.TextStyle(color: PdfColors.grey800)),
            ),
          if ((description ?? '').isNotEmpty)
            pw.Text(description!),
        ],
      ),
    );
  }
}