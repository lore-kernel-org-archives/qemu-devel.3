Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC257606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LPF8niYh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1ED-0001sj-HW; Mon, 30 Nov 2026 08:15:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EB-0001ro-G0
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:31 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1E9-0005Mf-Po
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:31 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so107299925e9.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044527; x=1796649327; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=z0hKM176+7dEncaAMzb0Qk1MS8DyMYx2D56fD9VbRgA=;
 b=LPF8niYhXr6X/yV7KAqjZiigomTZLcqi0Km8zIks5yRypfX07ieM9w/4B5hsCa5+NR
 x/f9usBpI8frbsFJUYgb+m/oCs6a/a7FuhDXku1CmmyjT0TLKSiOFNGBsUkqZFhWyA/j
 QEOIGK06lV0Y75TndZXkIJV848+tcgNbDUUoCRvbFZ5bhx0D5ghIqRGu/uR1vvWuy/7F
 xxGySfGS7LUTJzI1osbUxcg0zkkaWrfsZwSLf5WUYselsMYJM7YP15TWWA1pTrxI9iGF
 eivdraEzgvu/PTsmRTaCQq9Re+VFDXlyxty2fQiqt/2Ecao7jyPL4LP9yGc/1szafm+1
 wBFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044527; x=1796649327;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=z0hKM176+7dEncaAMzb0Qk1MS8DyMYx2D56fD9VbRgA=;
 b=yga3LjzuZuIjxNe6JYZcRunDAIx9vxKL9jRwDw96aNqNJpMPuJt1q3vxfp+j7uq5sY
 +Nme6Zk93U713ikfWOnLY6nZZl5pntBqn4DSbOOmXRfz7y6WG4dxaQysvjilcuSTaXrR
 CenCkq3dQ/CKiZMGxsV81hP9atPpsgRj1ybFK9TOsFMEZ4giowre78BFP/XRqEDVZkly
 LNRr9PkNMraGxVYOlRUaEZsmzEH+4JKywuUmoYrHVzZ6Ns78OOyR+2CP5/o6jF1QbFhX
 gHPnsn0V6w4sgPdng2w9Kc7STwbRCv2O9d2qAEog6gIM9J4tpmTMl97Qf54N02sH7oQT
 lICg==
X-Gm-Message-State: APuU4Z9dg1c0w2LfYtJtNm0+wVEXuWsVnzs3uV4wPSKHrzKuhEZypHlU
 VwgAZXmThWVqFZGwzeibimnkHCKCx1K1z0R4WrWzccyJCJQnmKyUxA20qvV3a0IHvng=
X-Gm-Gg: AZFdTZdW4yxhoVajvC3SXxgPCnKbg21NYMlVIj7xz57BfVcwlniz9+rcPT+fVq+jGOm
 jf5EQdot2U6/E4eGkYPtfISwAcMzo/Xw1UKjb58CNMlsmOUY4z/AWLA0/55tnjTJnMs/ZaFSqLd
 bk53E/+DeXUTl+qIqPdIZfcWcWo9z0/37oFC8chxje6nN4fwzgnC+Z4HM3FDO3jO/YLZ0pBC4Rd
 LcRzLtdqTzhavgG3D3MZwwkkSMeFLiTZRJlxsOqQoTe57Vbf33b2xeJtPsZ4fRfkQ3+WTN8tQHa
 o+1hs+c/AbVpMhJEF1tAFSeM1zV6KMU9Dmf8Ws7KIoU+MagAWfCHmRwuDuW12HptNDMj+aKuGhg
 /l+LMdYXtBEBPL4HBDNBxHyWPN3IsrQYOG50Og3bT7wk0b8Px5MiqG6dO3F5iGRgIqsZIF6Y6m3
 xRx5S6QYYcYeVrjwcIS9WkNUlU8bujibBwsaAFtZ57hilxCPSXEdbog4QbqgWVfJK887DyFVFqh
 +eQNjsKkgmvMOmYTuV4cH6KN5ud2B2ZmjbERAhJorO2HnBLqEewnb095Of6c1gVTwiX5A8Btb+W
 7TiTHrLwGjz4lKdrFfKvat/L3m3axw04WoNV46kXeZClLw/guA==
X-Received: by 2002:a05:600c:4f84:b0:4bb:5f3b:25a9 with SMTP id
 5b1f17b1804b1-4bb88820f39mr625045725e9.30.1796044527263; 
 Mon, 30 Nov 2026 05:15:27 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9065744esm530137735e9.1.2026.11.30.05.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:15:25 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 4717D5F88E;
 Mon, 30 Nov 2026 13:15:24 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PULL for 11.2 0/8] doc and testing updates
Date: Mon, 30 Nov 2026 13:15:15 +0000
Message-ID: <20261130131524.35590-1-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x329.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:

  Merge tag 'pbouvier/pr/fixes_11.2-20261127' of https://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)

are available in the Git repository at:

  https://gitlab.com/stsquad/qemu.git tags/pull-11.2-main-test-301126-1

for you to fetch changes up to 1b8266408913722b6f257f19865993e178f73a1a:

  docs/virtio: add note about virtio-gpu acceleration (2026-11-30 11:38:37 +0000)

----------------------------------------------------------------
testing and doc updates:

  - clean-up MAINTAINERS entries for consistency
  - update the security link in MAINTAINERS
  - fix-up immutable tuxboot URLs
  - remove unused headers in libqtest
  - update comment on cpu_io_recompile
  - add note on security status of accelerated virtio-gpu

----------------------------------------------------------------
Alex Bennée (6):
      MAINTAINERS: update Daniel's entries to be consistent
      MAINTAINERS: make LIU's entries consistent
      MAINTAINERS: use consistent capitalisation for Alistair
      MAINTAINERS: update security reporting links
      accel/tcg: update stale comment for cpu_io_recompile
      docs/virtio: add note about virtio-gpu acceleration

Brad Smith (1):
      tests/qtest: remove unused prctl/procctl headers

Marc-André Lureau (1):
      tests/functional: use immutable tuxboot kernel URLs

 MAINTAINERS                                  | 44 +++++++++++++---------------
 docs/system/devices/virtio/virtio-gpu.rst    | 12 ++++++++
 docs/system/security.rst                     |  5 ++++
 accel/tcg/translate-all.c                    |  6 ++--
 tests/qtest/libqtest.c                       |  6 ----
 .mailmap                                     |  1 +
 tests/functional/aarch64/test_tuxrun.py      |  4 +--
 tests/functional/riscv64/test_milkv_duo.py   |  4 +--
 tests/functional/riscv64/test_tt_atlantis.py |  2 +-
 tests/functional/riscv64/test_tuxrun.py      |  2 +-
 tests/functional/s390x/test_tuxrun.py        |  4 +--
 tests/functional/x86_64/test_tuxrun.py       |  4 +--
 12 files changed, 53 insertions(+), 41 deletions(-)

-- 
2.47.3


