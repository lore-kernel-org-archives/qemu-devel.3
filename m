Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C838606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 02:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QirJvAkK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xekEn-0004Ol-2F; Fri, 18 Dec 2026 21:31:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEi-0004OA-5s
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 21:31:52 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEg-0007Ab-6z
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 21:31:51 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f5298ef30cso22750265ad.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 18:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797647508; x=1798252308; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3ChIcoL0Br538/TRTYHwwe9f+mMotbfwNh+7+b3PWds=;
 b=QirJvAkKpZlanOAMCmswoOrIbj/Cnb9PapBLkfooMfePXr8HtC3G6lXbKE3skcj9GS
 ZqeeCnUK5BTNE2ia+nMPbeCReCRsH4i/rsavHyydLo0wKIB8kgcZ0U598dUxbhvT+dfj
 k4iQkY3EX6UXrkopDxX8b39BmJnZAUohj4l7f1hLrv/Q7Aaa75wPh1x5mYmszXlwz7Td
 8MDEjK+vxLR+Aefet7htA3sfOFPXDHZL7EZS850meH/3nA0pCvhZNodPT0O8PtTo31JQ
 6mXCuTTydX/mwTWQGjXPYjYQe8S/9hON1S5pv2Sn08wDhyqIH18AUW7pVSnnhtHq2ikq
 fJYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797647508; x=1798252308;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3ChIcoL0Br538/TRTYHwwe9f+mMotbfwNh+7+b3PWds=;
 b=k1ZUS4eEw41dnhJB1dXFbrRtFqG3KMnbaD7a2L5HuKnhh4B5vLwwqZgKutCdtMhR+f
 Rm4FpRNFsfJhoqnAPvbNg3g9YlvczlZ0ZHN32n+JJQ0HEcN7l7Gorp2+7oSpkV0tMBKG
 nmygOxs3gfebRt0dao39VcbOyQNN2uFLFhNpCXp87g5nfCUKrkXf523crbtVc+uBSx10
 rWmg0iL6OMMinNEyHcwxY4Qm2Mn9deFr1AzuKrsV8hOA24pIBKvcRbKb+yKnnzS8PH8s
 PPAuVps0i7VolDU0mNKifilkeYoELGwnMltKSHi34WPDeLlH4otkvCCBYOEru6uSBZ2v
 8bfQ==
X-Gm-Message-State: AB4q+uH80kt+DvMmC6dZ98sJ5ugN1ceiWm2xATXpCvwACHRV1wdQmvUg
 l+UaAi3vC21OUprNhGKOdSX5GKFqz84/p+NeDx3hOwLy5Fj2PtJMbqULrcieFOMC
X-Gm-Gg: AZFdTZcKlgLMzAXDgHyzsUFuRe3pYoOcuVf6KZOSsnb8bIgjsHe0Uw2LkTms0SXSppt
 cK+Ync8mUIqYXabV4hjSIKX9oUwDLeNW9ZnuQeLVHpSf7E9NSx0m9Psb4RhBC4YHIuXVSWvDrOS
 Pv+lR+JEqqDhPX5wEIHXTS6K8Bmk9Q79VYrtjVtvET7u79oepmFGcZeYB8g16RDm0suKqLML5qg
 bQEI572+HrnqjNaRu0K/u/m7oJD+qJMDq2AImB78SUdDRIWG0p01JsIojDHQCfXreuVC1Vp84GS
 eDmj8rebLvutC3pcZGbMfRagwvLbrLs/pZjse4/jSJq5+oegjjuU0gWhNGLy4Wigd9juuTRlXsr
 W90jREmjiH6wSbieB+sVQ9pQaJYqzsSGuuvR3El3h98p9SpWKolqArvQXUekEQPNaqeXaxxYaBp
 rJQk0wyRbsYGpOY7tjhBk0xLrqeyF38EkI3aziCnBMmjLkRIxUYl/UljtENIegcxWlhxr8eom3Y
 M+ILQ7PzdW8ykJagOXk5LdACnYLoTuxSwFNO7y0dCt9b6WZNmhThz5aaN6rQ3pNaC/4eYuHfQzY
 M46on1IFAW8juCpsRqKUfKdTbbXhDwv4bnL3EyyyXmKuioqU
X-Received: by 2002:a17:902:ecc2:b0:2f0:3123:8995 with SMTP id
 d9443c01a7336-2f58cfde794mr3109895ad.22.1797647507672; 
 Fri, 18 Dec 2026 18:31:47 -0800 (PST)
Received: from [127.0.1.1] ([14.19.74.200]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212a89sm2179295ad.24.2026.12.18.18.31.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:31:47 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Subject: [PATCH 0/5] target/riscv: Fix memory ordering for Ztso and Zalasr
Date: Sat, 19 Dec 2026 10:27:10 +0800
Message-Id: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAH7rJWsC/y2NywrCQAxFf6VkbcAZq4z+iriYR9pmMVNJSlFK/
 90oLg+ce+4GSsKkcOs2EFpZeW4G7tBBnmIbCbkYgz/6i/Mu4MAvFNa8YqU6yxtnKZZoI/4Vh8G
 fzmEo/bVPESz0FLLV7+T+ME5RCZPElqdvukZdSGDfP8S9/ySNAAAA
X-Change-ID: 20261218-fix-riscv-memory-ordering-20261211-82358fd494ba
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Tao Tang <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797647502; l=3316;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=o5x1gdDj7OCEMz/bfax/6gAHgu2JFFtjxZsTPxTT26s=;
 b=DB1iA9pdnZK1MjFkzbqao11SDlzHTlObEYNC/Sq4icfBYT3aHpuS7jB+DStIpq9r3SbXnPKSf
 Bh63c5mO/1jAV3ZLfXhwxqdgB/pvNG5aVvwTyyERZEHoHKmsG7rd3Ue
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x634.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series fixes several memory ordering issues in the
implementation of the Ztso and Zalasr extensions.

Some of these fixes were previously submitted and reviewed as
standalone patches, which made it harder to review the changes
as a whole.

This series brings these fixes together and adds corresponding
TCG regression tests.

Previous standalone patches:
Ztso (floating-point, v1):
https://lore.kernel.org/qemu-devel/20261205-fix-rvtso-float-ldst-v1-1-732e67e99e9b@gmail.com/

Ztso (vector, v2):
https://lore.kernel.org/qemu-devel/20261125-fix-rvtso-vector-stride-v2-1-4aa58066e0b3@gmail.com/

Zalasr (v1):
https://lore.kernel.org/qemu-devel/20261205-fix-zalasr-mo-v1-1-3b005187e35d@gmail.com/

The two Ztso patches remain unchanged. The standalone Zalasr patch
used full memory barriers before and after .aqrl loads. In this
series, these barriers are relaxed to enforce only the ordering
required by Zalasr.

For background on the fixes, please refer to the previous patches
and discussions linked above.

Here, I would like to focus on some of the issues I encountered
while developing the tests.

For Ztso, the MP (Message Passing) litmus test checks W->W and
R->R ordering, while the LB (Load Buffering) litmus test checks
R->W ordering.

For Zalasr, the MP litmus test checks R->R ordering, while the
SB (Store Buffering) litmus test checks W->R ordering.

The forbidden outcomes were observed in both MP and SB on the
unpatched QEMU. However, I could not observe the forbidden outcome
in LB, even after increasing the number of iterations to 20000000.

After some investigation, it appears that although weakly ordered
architectures may allow such reordering, their microarchitectural
implementations do not necessarily exhibit this behavior.Some experiments[1] 
also showed that the LB outcome was not observed on most of the AArch64
systems tested. This is consistent with my observations.

I have kept the LB test to cover the R->W ordering required by
Ztso. Please let me know if you think it should be removed.

[1] https://diy.inria.fr/aarch64/tests.html

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
WX Chen (5):
      target/riscv: add RVTSO memory ordering for floating-point memory accesses
      target/riscv: add RVTSO memory ordering for vector memory accesses
      target/riscv: fix release ordering in Zalasr gen_load_acquire
      tests/tcg/riscv64: test Ztso with FP and whole-register RVV accesses
      tests/tcg/riscv64: test Zalasr load release ordering

 target/riscv/tcg/insn_trans/trans_rvd.c.inc      |   9 +
 target/riscv/tcg/insn_trans/trans_rvf.c.inc      |  10 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc      |  56 +++++-
 target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc |  10 +-
 target/riscv/tcg/insn_trans/trans_rvzfh.c.inc    |   8 +
 tests/tcg/riscv64/meson.build                    |  24 +++
 tests/tcg/riscv64/test-zalasr.c                  | 150 ++++++++++++++++
 tests/tcg/riscv64/test-ztso.c                    | 216 +++++++++++++++++++++++
 8 files changed, 474 insertions(+), 9 deletions(-)
---
base-commit: fed0d8d56bfb507efe66c757cd0b8e41dac3e61f
change-id: 20261218-fix-riscv-memory-ordering-20261211-82358fd494ba

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


