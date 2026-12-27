---
title: ''
summary: ''
type: landing
aliases:
  - /author/ariella-l.-gladstein/
  - /author/ariella-l-gladstein/
  - /author/ariella-gladstein/
  - /project/
  - /projects/

sections:
  - block: resume-biography-3
    content:
      username: me
      text: |-
        I am a project scientist in Human Genetics with [Amy Goldberg](https://www.goldberglab.org/).
        I am interested in using genomic data to learn about evolutionary history,
        and have focused my work on recent demographic history of populations.
        I enjoy tackling large computational problems in order to answer biological questions.

        When I'm not working in the lab, I like to play with [my dog](/dogs/),
        and train in [circus arts and figure skating](/activities/).
      headings:
        about: About me
        interests: Research interests
        education: Education
    design:
      background:
        gradient_mesh:
          enable: false
      spacing:
        padding: ["75px", "0", "75px", "0"]
      name:
        size: sm
      avatar:
        size: large
        shape: circle
  - block: features
    id: skills
    content:
      title: Skills
      items:
        - name: Python
          icon: hb/python
          description: ""
        - name: Command line
          icon: hero/command-line
          description: ""
        - name: Git
          icon: devicon/git
          description: ""
        - name: HPC/HTC
          icon: hero/circle-stack
          description: ""
        - name: Cloud Computing
          icon: hero/cloud
          description: ""
        - name: Containers
          icon: devicon/docker
          description: ""
        - name: Genomics
          icon: hero/beaker
          description: ""
        - name: Data Science
          icon: hero/chart-bar
          description: ""
    design:
      layout: grid
  - block: resume-experience
    id: experience
    content:
      username: me
    design:
      date_format: 'Jan 2006'
  - block: collection
    id: publications
    content:
      title: First-author Publications
      count: 0
      filters:
        folders:
          - publications
        category: First author
    design:
      view: date-title-summary
  - block: collection
    id: coauthored-publications
    content:
      title: Coauthored Publications
      count: 0
      filters:
        folders:
          - publications
        category: Coauthor
    design:
      view: date-title-summary
  - block: collection
    id: talks
    content:
      title: Talks and Posters
      filters:
        folders:
          - events
      count: 10
    design:
      view: card
  - block: press-grid
    id: projects
    content:
      title: Press
      items:
        - title: Over 1 Million Jobs Have Run on UA's Ocelote Supercomputer
          url: https://it.arizona.edu/over-1-million-jobs-have-run-uas-ocelote-supercomputer
        - title: Pegasus helped Ecology and Evolutionary Biology graduate student at the University of Arizona shed light on human population history
          url: https://pegasus.isi.edu/2018/12/10/pegasus-helped-ecology-and-evolutionary-biology-graduate-student-at-the-university-of-arizona-shed-light-on-human-population-history/
        - title: Supporting UA Researchers with Computing Resources
          url: https://it.arizona.edu/supporting-ua-researchers-computing-resources
        - title: Student soars with research computing resources
          url: https://university-of-arizona.dcatalog.com/v/UITS-Annual-Report-2018/?page=6
  - block: contact-info
    id: contact
    content:
      title: Contact
      text: "Email me or connect through the profiles below."
      username: me
      email: algladstein@gmail.com
---
