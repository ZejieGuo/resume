// Build: typst compile --font-path assets/fonts resume.typ
// Watch: typst watch --font-path assets/fonts resume.typ
#set document(title: "Zejie Guo — Software Engineer", author: "Zejie Guo")
#set page(paper: "a4", margin: (x: 19mm, y: 16mm))
#set text(font: "Poppins", size: 10.25pt, fill: rgb("#222222"), lang: "en")
#set par(leading: 5.5pt, spacing: 7.5pt, linebreaks: "optimized")
#set list(marker: [•], indent: 0pt, body-indent: 7pt, spacing: 8.1pt)

#show link: set text(fill: rgb("#4c4fdd"))
#let medium(body) = text(weight: 500, body)
#let semi(body) = text(weight: 600, body)
#let metric(body) = box(semi(body))
#let underlinked(url, body) = link(url, underline(body))
#let contact(file, label, height: 8pt) = box[
  #box(baseline: 1pt, image(file, height: height, alt: ""))#h(3pt)#label
]
#let role(title, dates, above: 11pt) = block(above: above, below: 7.5pt, sticky: true)[
  #semi(title) · #emph(dates)
]

#show heading.where(level: 1): it => block(
  width: 100%,
  above: 10pt,
  below: 5.5pt,
  sticky: true,
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 13pt, weight: 600, upper(it.body)),
    line(length: 100%, stroke: 0.45pt + rgb("#a0a0a0")),
  ),
)

// Center the one-page layout within the equal top and bottom margins.
#show: body => align(horizon, body)

#let portrait-size = 36mm
#grid(
  columns: (1fr, portrait-size),
  column-gutter: 12pt,
  align: (left + bottom, right + top),
  block(
    inset: (bottom: 12pt),
    stack(
      dir: ttb,
      text(size: 30pt, weight: 500, bottom-edge: "descender")[Zejie Guo],
      5pt,
      text(size: 13pt, bottom-edge: "descender")[Software Engineer],
      10pt,
      [
        #contact("assets/email.svg", link("mailto:zoe27gzj@gmail.com")[zoe27gzj\@gmail.com])
        #h(12pt)
        #contact("assets/location.svg", [Zurich, Switzerland], height: 9pt)
        #h(12pt)
        #contact("assets/github.svg", underlinked("https://github.com/ZejieGuo?tab=repositories")[GitHub])
      ],
    ),
  ),
  box(
    width: portrait-size,
    height: portrait-size,
    radius: portrait-size / 2,
    clip: true,
    place(
      top + center,
      image(
        "assets/portrait-bw.png",
        width: portrait-size,
        height: portrait-size * 1402 / 1122,
        alt: "Portrait of Zejie Guo",
      ),
    ),
  ),
)

= Work Experience
#block(above: 0pt, below: 0pt)[#medium[AVIAN IoT] · Zurich, Switzerland]
#role([Junior Software Engineer], [Oct 2025 – Jan 2027], above: 8pt)
- #medium[Computer vision and AI.] Owned #semi[Smart Filter] from concept to production, cutting false alarms by #semi[90%] with an AI workflow that suppressed routine heat alerts from forklift operation and welding. Built a pipeline to collect and annotate alarm data and used the dataset to iteratively improve the filter’s performance.

- #medium[Edge deployments.] Independently rolled out multiple software features to #metric[800+ IoT edge devices].

- #medium[Multi-sensor data fusion.] Detected edges in RGB images and projected them onto thermal images to make object boundaries easier to distinguish.

- #medium[#underlinked("https://www.avian-iot.com/en/fire-watch")[Fire Watch].] Built a public map of #semi[3,500+ industrial fire incidents] and automated web report collection and map updates using PostgreSQL.

- #medium[AI video editing.] Designed a reusable AI editing workflow with FFmpeg and Remotion to turn thermal alarm footage into branded videos for the team.

#role([Software Engineer Intern], [Mar 2025 – Oct 2025])

- #medium[On-device motion detection.] Designed a real-time thermal motion filter that runs directly on industrial camera hardware and achieved #metric[95% accuracy] on an industrial dataset.

- #medium[Camera calibration.] Independently carried out bi-spectrum camera calibration, from researching the method and building the calibration board to estimating intrinsics and extrinsics with a reprojection error below #metric[0.2 px].

- #medium[Predictive maintenance.] Developed an algorithm to flag sustained deviations from historical temperature patterns.

= Technical Skills
#{
  let skill(label, tools) = block(
    above: 5.5pt,
    below: 5.5pt,
    par(hanging-indent: 12pt)[#medium(label) · #tools],
  )
  skill([Programming], [Python, C++, SQL])
  skill([AI and computer vision], [Workflow automation, RAG, fine-tuning, object tracking, OpenCV, PyTorch, TensorFlow, scikit-learn])
  skill([Infrastructure], [AWS, Docker, Linux, Git, CI/CD, IaC])
  skill([Engineering], [Modular design, unit and integration testing, performance optimization])
}

= Projects & Publications
#medium[
  #underlinked("https://github.com/ZejieGuo/analyze_sustainability_report_with_ai")[
    Sustainability Report Analysis with RAG
  ]
] \
Built a RAG pipeline for LLM-powered Q&A on sustainability reports, using semantic chunking and table enrichment to improve retrieval from PDF tables and charts.

#v(3pt)
#semi[Enhancing Text-to-Image Alignment with Retrieval-Augmented GPT for Historical Event Reconstruction: Evaluating with Multimodal LLMs] \
#emph[Conference presentation · Digital Humanities 2025, Lisbon · Paul Fortier Prize candidate]

#v(3pt)
#semi[Bringing Rome to Life: Evaluating Historical Image Generation] \
#emph[CHR 2024, Aarhus · CEUR Workshop Proceedings 3834] · #underlinked("https://ceur-ws.org/Vol-3834/paper58.pdf")[PDF]

= Education
#medium[University of Zurich] · Zurich, Switzerland · Feb 2022 – Oct 2025 \
M.A. in Computational Linguistics and Language Technology · Minor in Neuroinformatics

#v(3pt)
#medium[Xiangnan University] · China · Sep 2017 – Sep 2021 \
B.A. in English Linguistics

#v(4pt)
#medium[Languages] · English, Chinese
