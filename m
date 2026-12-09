Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C895606A330
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=plB55DJ/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbKuB-000466-5P; Wed, 09 Dec 2026 11:52:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3m4UZawgKCmwUOSSMRSgQYYQVO.MYWaOWe-NOfOVXYXQXe.YbQ@flex--keiichiw.bounces.google.com>)
 id 1xbKnA-0003Fk-Qb
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 11:45:20 -0500
Received: from mail-oi1-x247.google.com ([2607:f8b0:4864:20::247])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3m4UZawgKCmwUOSSMRSgQYYQVO.MYWaOWe-NOfOVXYXQXe.YbQ@flex--keiichiw.bounces.google.com>)
 id 1xbKn8-0003VA-Lp
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 11:45:20 -0500
Received: by mail-oi1-x247.google.com with SMTP id
 5614622812f47-4c467e19391so1550211b6e.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 08:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796834715; x=1797439515; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=v5HJ4gP8sjVb3qQK4tb4ebPu0Sg9evaA7PyewnCv8GU=;
 b=plB55DJ/C1IYqxXyg/dEKdpVNr/xWEvcybOSmxV+CHZFc/mA5aG1tFyGN9am2k0gK9
 4faXfBr9dH81uQ/WJZLFPaPif8Z9mUmPNvw1m0XNlidgnPJQHIhHaa/gEDvv/7Uxj455
 n7mdj3GRginYYhA0l6ERUNRPM8qmb8t2SIlIY494IoUEqqbwA+0Mj0Ac2bkqszQOgC16
 4yYGCiKXyz2bgTn2Uf8h+QUJafNymQa+Ai0JvQXnHRVCGKaAA1EXzcQVnA/aL/8RvbLg
 AFwrKqHk0YL5eZB9HlbUCa8N+POAU5LXb1eTyIw1k6g+KG+r5xFUEpNejBTO+zt6CyQd
 J4cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796834715; x=1797439515;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=v5HJ4gP8sjVb3qQK4tb4ebPu0Sg9evaA7PyewnCv8GU=;
 b=ruT0cdFFM2GWlqBfuVLPcjHeVxY7EFTyi45SbLeyYY+wylcJ34SWyttxk0hDP0+5ZE
 iR/HZTV3Dj15D4g3iugFaoSaD8Q+mYbuYbzuEopmCVM0wCYn5J19l4axUdD8SuZgiDjf
 NOMuZEqbIMNajbhX4ngq2Wy27wFqPqdqC43JR9b5fQ7xp5wBcLSNByO2kh3sGUGW2eVl
 cFpL0VUT5XK25eklQd4++/LHJcTpVB2ODX7QD7F2uUymvLb0x2prHmQNqZNHZaPqtcAR
 oZJ1F9bcIrMPUuDrJuCz1uGQ8FcLg7hz66TxLyNSfBRiXB+aXKMpnmDI5arkYg97q+n/
 0zDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH2T23pZiXdljMCfhLiYmwuGiv9qbMZat2SCBofefeym2+Es/mQnezTsMn8hRe2gCub8cUn4hTJHrBQ@nongnu.org
X-Gm-Message-State: APuU4Z9TqUyl378LInkOI/x/WHSzYQ7SDfQl6tX5rfB/xzz6WK6wkZ2X
 e/MsrjBv+YdQCExv21+PgiWUAPmUFwJvmYqCa9ok8xMdLEBDYEv6pflvltErJb+lRQFd/CecZs7
 HbYHYdqjKe3s6ng==
X-Received: from ilbel3-n1.prod.google.com
 ([2002:a05:6e02:5003:10b0:542:f469:6209])
 (user=keiichiw job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:308b:b0:55b:f88d:6ed4 with SMTP id
 5614622812f47-57f93d5dc7dmr2475345b6e.22.1796834715071; 
 Wed, 09 Dec 2026 08:45:15 -0800 (PST)
Date: Wed,  9 Dec 2026 10:45:10 -0600
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209164510.4145983-1-keiichiw@google.com>
Subject: [ANNOUNCE] lean-virtio: executable Lean 4 specification for VIRTIO 1.4
From: Keiichi Watanabe <keiichiw@google.com>
To: virtio-dev@lists.linux.dev, virtualization@lists.linux.dev, 
 qemu-devel@nongnu.org
Cc: Joe Hattori <hattorij@google.com>, Jonathan Protzenko <protz@google.com>, 
 Andrew Walbran <qwandor@google.com>, Dmitry Torokhov <dtor@google.com>,
 Will Deacon <will@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
 Jason Wang <jasowang@redhat.com>, 
 Anatol Belski <anbelski@linux.microsoft.com>, Dylan Reid <dgreid@gmail.com>, 
 Daniel Verkamp <drv@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::247;
 envelope-from=3m4UZawgKCmwUOSSMRSgQYYQVO.MYWaOWe-NOfOVXYXQXe.YbQ@flex--keiichiw.bounces.google.com;
 helo=mail-oi1-x247.google.com
X-Spam_score_int: -97
X-Spam_score: -9.8
X-Spam_bar: ---------
X-Spam_report: (-9.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.181,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 09 Dec 2026 11:52:31 -0500
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

We are announcing lean-virtio [1], an open-source, executable Lean 4
specification of OASIS VIRTIO 1.4 CS01. It currently covers
Split/Packed virtqueues, Modern PCI/MMIO transports, and
Console/Entropy devices, and we plan to expand coverage going forward.
We also publish a side-by-side HTML viewer [2] mapping the OASIS text
to Lean (no Lean installation required):

Repo:   https://github.com/google/lean-virtio
Viewer: https://google.github.io/lean-virtio/

We see three main benefits to this approach:

1. Improving spec clarity and correctness through formalization
   Formalizing the OASIS text in Lean surfaced 26 ambiguities,
   omissions, and spec bugs [3] -- for example, a missing read barrier
   in the Split used-ring consumer pseudocode (=C2=A72.7.8.3 / =C2=A72.7.14=
). We
   are happy to discuss them here and also plan to upstream
   clarification proposals to virtio-comment@. Proving theorems and
   witnesses over the formalization further shows that, at the spec
   level, the rules are mutually consistent once those issues are
   resolved.

2. Formal verification of implementations (WIP)
   Using Aeneas [4] to translate Rust to Lean 4, we are verifying both
   a guest driver (virtio-drivers [5]) and a VMM (crosvm [6]). Beyond
   spec conformance, we aim to prove safety under adversarial peers:
   e.g., that a VMM stays safe against a malicious guest (such as
   panic-freedom and termination, depending on the VMM and verifier),
   as well as driver safety under an untrusted host.

3. Using the spec as an executable oracle
   Because the Lean spec is executable, it compiles into a standalone
   oracle for differential testing. The repo includes a lightweight C99
   trace recorder and offline auditor (with a QEMU walkthrough [7], and
   no Lean linkage in the VMM/device under test). While existing
   fuzzing mostly targets crashes, this also catches subtler spec
   violations. It complements frameworks like virtio-villain [8];
   running its in-scope tests against lean-virtio helped cross-validate
   both the spec and a few edge-case test assumptions.

We have also run preliminary tests against several open-source VMMs and
guest drivers. We have started reporting the issues we found and will
continue reporting the rest to each project as we go.

Feedback is very welcome!

Best regards,
Keiichi Watanabe and Joe Hattori

[1] https://github.com/google/lean-virtio
[2] https://google.github.io/lean-virtio/
[3] https://google.github.io/lean-virtio/?view=3Dambs
[4] https://github.com/AeneasVerif/aeneas
[5] https://github.com/rcore-os/virtio-drivers
[6] https://github.com/google/crosvm
[7] https://github.com/google/lean-virtio/blob/main/conformance/auditor/QEM=
U_GUIDE.md
[8] https://github.com/weltling/virtio-villain

