#let maroon = rgb("#822434")
#let linkblue = rgb("#000C8B")
#let RULE = 220.7pt

#set document(title: "Guglielmo Gemignani, CV", author: "Guglielmo Gemignani")
#set page(
  width: 595.5pt,
  height: 842.25pt,
  margin: (left: 0pt, right: 0pt, top: 30pt, bottom: 24pt),
  background: place(top + left, dx: RULE, rect(width: 1.4pt, height: 100%, fill: maroon)),
)
#set text(font: "Poppins", size: 9pt, fill: black, hyphenate: false,
  top-edge: 0.75em, bottom-edge: -0.25em)
#set par(justify: false, leading: 3pt, spacing: 7pt)
#show link: it => text(fill: linkblue, underline(it))

#let heading-l(title) = block(above: 16pt, below: 13pt)[
  #text(font: "Tenor Sans", size: 13pt, tracking: 2pt, kerning: false)[#upper(title)]
]

#let side = (body) => pad(left: 33pt, right: 16pt, body)
#let main = (body) => pad(left: 27.2pt, right: 47.5pt, body)

#let job(title, dates, company, bullets, keywords) = block(below: 14pt, breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    align: (left, right + horizon),
    par(justify: false, text(size: 11.5pt, weight: "medium", fill: maroon)[#title]),
    box(text(size: 9pt)[#dates]),  // a date never wraps
  )
  #v(-4pt)
  #text(size: 9pt, weight: "semibold")[#company]
  #v(1pt)
  #bullets
  #v(1pt)
  #par(text(size: 9pt)[#emph[Keywords]: #keywords])
]

#let edu(degree, school, note, years) = block(below: 11pt)[
  #text(size: 12pt, weight: "medium")[#degree]
  #v(-2pt)
  // The original bullets the school line and indents it under the degree.
  #list(indent: 8pt, body-indent: 9pt)[
    #text(size: 9pt, weight: "semibold")[#school] \
    #text(size: 9pt)[#note, #box(years)]
  ]
]

#let extra(title, note) = block(below: 9pt)[
  #list(text(size: 9pt, weight: "semibold")[#title])
  #v(-4pt)
  #pad(left: 10.5pt, text(size: 9pt)[#note])
]

#set list(
  marker: box(baseline: -1.2pt, circle(radius: 1.5pt, fill: black)),
  indent: 0pt,
  body-indent: 7.5pt,
)

// ---------------------------------------------------------------- page 1
#grid(
  columns: (RULE, 1fr),
  side[
    #align(center)[
      #box(clip: true, radius: 50%, width: 128pt, height: 128pt)[
        #image("photo.jpg", width: 128pt, height: 128pt, fit: "cover", alt: "Portrait of Guglielmo Gemignani")
      ]
    ]

    #heading-l[Contact]

    #grid(
      columns: (22pt, 1fr),
      row-gutter: 11pt,
      align: (center + horizon, left + horizon),
      image("icon-web.png", width: 10pt), link("https://g-gemignani.github.io")[g-gemignani.github.io],
      box(fill: black, radius: 1.5pt, width: 10pt, height: 10pt, align(center + horizon, text(size: 7pt, weight: "bold", fill: white)[in])), link("https://www.linkedin.com/in/guglielmo-gemignani")[guglielmo-gemignani],
      image("icon-mail.png", width: 11pt), link("mailto:guglielmogemignani@gmail.com")[guglielmogemignani\@gmail.com],
      image("icon-pin.png", width: 8pt), text(size: 9pt)[81369 Munich, Germany],
    )

    #heading-l[Education]

    #edu[PhD Visitor][Carnegie Mellon University][Research at the CORAL Laboratory][2014–2015]
    #edu[PhD in Robotics and Artificial Intelligence][Sapienza, University of Rome][#emph[Thesis]: Knowledgeable Robots Through Multimodal HRI][2012–2016]
    #edu[Laurea Magistrale in Electronic Physics][Sapienza, University of Rome][#emph[Thesis]: Study of the Readout System of a Microcapillary Position Detector Filled with Scintillating Liquid][2010–2012]
    #edu[Laurea Triennale in Physics][Università degli studi di Pisa][#emph[Thesis]: Numerical Solution of the One-Dimensional Schrödinger Equation][2007–2010]

    #heading-l[Languages]

    #block(below: 10pt)[#box[Italian (mother tongue),] #box[English (fluent),] #box[German (advanced),] #box[French (basic)]]
  ],
  main[
    #pad(right: -22pt)[#text(size: 28pt, weight: "medium")[Guglielmo Gemignani]]
    #v(-2pt)
    #text(size: 17pt, fill: maroon)[Head of Software]

    #heading-l[Profile]

    #par[
      A robotics and AI expert with 14 years of experience in research and industry,
      and more than eight years leading engineering teams. Currently leads the software department of
      a startup building uncrewed aerial systems, covering drone software and
      Ground Control Stations, from architecture and autonomy to simulation,
      software QA, and compliance with aerospace standards. Also works with
      LLMs and AI, and on AI and IT compliance. Holds a PhD in
      Robotics and Artificial Intelligence. Author of 20+ academic
      publications and inventor on two granted US patents.
    ]

    #heading-l[Work Experience]

    #job[Head of Software][Jul 2026 – Present][Twentyfour Industries | Munich][
      - Lead the software department of a startup building uncrewed aerial systems.
      - Responsible for drone software and Ground Control Stations, from architecture and autonomy to simulation and software quality assurance.
      - Work with AI and large language models (LLMs), and on AI and IT compliance.
      - Own compliance with aerospace standards, and hire and grow the engineering organization.
    ][UAS, Ground Control Stations, Autonomy, Simulation, LLMs, AI, AI & IT Compliance, SW QA, Aerospace Standards, Hiring]

    #job[Head of Robotic Integration][Mar 2022 – Jul 2026][Magazino, a Jungheinrich company | Munich][
      - Line manager and technical lead for a team of 20+ developers across two companies.
      - Responsible for robot architecture design, behavior development, robot simulators, and software and hardware quality assurance.
      - Focus on developing high-level software for autonomous robots, including #link("https://www.youtube.com/watch?v=GkgxTrbMg0s")[TORU], #link("https://www.youtube.com/watch?v=LX86Kj5-U3I")[SOTO], and #link("https://www.youtube.com/watch?v=R-jDYvZLctU")[Jungheinrich EAE 212a].
      - Managed a commercial Behavior Tree framework that multinational companies adopted. It contributed to the acquisition of the company.
      - SOTO won the Best of Industry Award 2024 in robotics. The EAE 212a won the iF Design Award and the Red Dot Award in 2026.
    ][Scrum, SAFe, Product Owner, Product Requirements, Behavior Trees, VDA5050, SW & HW QA, ROS, Unity, Gazebo, GitLab, Docker, Testing Strategy]

    #job[Team Lead Behaviors & Reasoning][Jan 2018 – Mar 2022][Magazino GmbH | Munich][
      - Supervised a multidisciplinary team, specializing in robot behavior development, data analysis, and software QA.
      - Brought two products to launch with the team: #link("https://www.youtube.com/watch?v=LX86Kj5-U3I")[SOTO] (Best Product, LogiMAT 2018) and #link("https://www.youtube.com/watch?v=1FGD0V1_jPE")[ACROS.AI].
      - Responsible for software testing, data analysis, and agile development practices.
    ][Behavior Trees, Automated Planning, SW QA, Gazebo, Buildbot, Data Analysis, Jupyter, GCP]
  ],
)

#pagebreak()

// ---------------------------------------------------------------- page 2
#grid(
  columns: (RULE, 1fr),
  side[
    #heading-l[Skills]

    #block(below: 10pt)[
      #list(
        spacing: 9pt,
        [Agile Development],
        [Nonviolent Communication],
        [Leadership],
        [Python, C++, Rust, Bash, Prolog, Nix],
        [ROS],
        [NixOS, Debian (Ubuntu), macOS],
      )
    ]

    #heading-l[Additional Experience]

    #extra[Author, maintainer and contributor, open and closed source projects][#emph[Repositories]: #box[#link("https://github.com/g-gemignani/nixos-config")[nixos-config]], #box[#link("https://github.com/ros/diagnostics")[ros/diagnostics]], #box[#link("https://github.com/aiplan4eu/UP4ROS2")[UP4ROS2]], #box[#link("https://github.com/yuce/pyswip")[pyswip]], #box[#link("https://github.com/iocchi/PetriNetPlans")[PetriNetPlans]], #box[#link("https://github.com/ros/geometry2")[ros/geometry2]], behavior_trees, robot_state_reasoning, topological_graph_planner, and others.]
    #extra[European Project Reviewer][#emph[Project]: #link("https://sciroc.eu")[SciRoc] (EU-H2020)]
    #extra[Program committee member and reviewer for international conferences][#emph[Conferences]: IJCAI, ECAI, AI\*IA, and others.]
    #extra[International Research Project Contributor][#emph[Projects]: AIPlan4EU (EU-H2020 funded project), RoboDevOps (Bavarian funded project)]
    #extra[RoboCup 2013: Team Leader, and developer of coordination and behaviors, of the SPQR team][#emph[Achieved 1st place at Iran Open 2013 & 3rd place at German Open 2013]]
  ],
  main[
    #job[Senior Robotics Software Engineer][Mar 2017 – Dec 2017][Magazino GmbH | Munich][
      - Led the development of behaviors, navigation, and deployment for #link("https://www.youtube.com/watch?v=GkgxTrbMg0s")[TORU], an autonomous mobile robot.
      - TORU won Best ROS-Based Product at the ROS Awards 2020.
    ][ROS, Behavior Trees, Django, Diagnostics, Prolog, Error Modeling and Handling]

    #job[Robotics Software Engineer][Nov 2015 – Mar 2017][Magazino GmbH | Munich][
      - Developed navigation algorithms and behaviors for autonomous robots. TORU launched in 2016.
      - Improved the performance and reliability of robots in changing environments.
    ][ROS, Move Base, Topological Graph Planner, NetworkX, Django, Behavior Trees]

    #heading-l[Selected Publications]

    #text(size: 12pt, weight: "medium", fill: maroon)[Patents]
    #v(2pt)
    #list(
      spacing: 7pt,
      [#emph[Capabilities for error categorization, reporting and introspection of a technical apparatus.] *G.~Gemignani*, M. Grimm, M. Tenorth. US patent #link("https://patents.google.com/patent/US12589490B2/en")[US12589490B2], granted 2026. European application pending.],
      [#emph[Controlling an apparatus, e.g., a robot, with a behavior tree.] *G.~Gemignani*. US patent #link("https://patents.google.com/patent/US12379711B2/en")[US12379711B2], granted 2025. European application pending.],
      [#emph[Testbench for robot behavior trees.] C. Ngan, M. Maerz, *G.~Gemignani*. European application #link("https://patents.google.com/patent/EP4647920A1/en")[EP4647920A1], filed 2024, pending.],
      [#emph[Tasking robots using a job data structure.] *G.~Gemignani*, R. Mansilla Martin, M. Grimm, M. Maerz, M. Tenorth, C. Ngan. European application #link("https://patents.google.com/patent/EP4647217A1/en")[EP4647217A1], filed 2024, pending.],
    )

    #v(4pt)
    #text(size: 12pt, weight: "medium", fill: maroon)[Papers]
    #v(2pt)
    #list(
      spacing: 7pt,
      [#emph[Planning for Automated Testing of Implicit Constraints in Behavior Trees.] U. Köckemann, D. Calisi, *G.~Gemignani*, J. Renoux, and A. Saffiotti. International Conference on Automated Planning and Scheduling, ICAPS 2023.],
      [#emph[Dialogue with Robots to Support Symbiotic Autonomy.] A. Vanzo, D. Croce, E. Bastianelli, *G.~Gemignani*, R. Basili, D. Nardi. Dialogues with Social Robots, pp. 331-342, 2017.],
      [#emph[Living with Robots: Interactive Environmental Knowledge Acquisition.] *G.~Gemignani*, R. Capobianco, E. Bastianelli, D. D. Bloisi, L. Iocchi, D. Nardi. Robotics and Autonomous Systems, RAS 2016.],
      [#emph[Multi-Robot Search for a Moving Target: Integrating World Modeling, Task Assignment and Context.] F. Riccio, E. Borzi, *G.~Gemignani*, and D. Nardi. International Conference on Intelligent Robots and Systems, IROS 2016. RoboCup Best Paper Award.],
    )

    #v(6pt)
    #link("https://g-gemignani.github.io/publications/")[...full list of publications]
  ],
)
