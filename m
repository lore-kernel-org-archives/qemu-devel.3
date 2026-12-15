Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9980606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oj5aE9CZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTwZ-0005x4-Jy; Tue, 15 Dec 2026 09:55:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTw0-0005Vl-7T
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:55:20 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTvy-0000Fb-Ne
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:55:19 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b8eab3b6b5so708967a91.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346517; x=1797951317; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WMTpHAB6gV9RnM2jnfhy7NSZePbgXD6174edILBaeVc=;
 b=oj5aE9CZJMXx52eBcbAzAFfX7ypr55WJqUfQsrDo77yzZr/s6RfKKKXWV2thN3BAft
 Uqis0IQDU+aL7u2Xk4ph1aGHYF1D8GV310zK48SJ1tfPTQ0YfT2obFkh0PuPnYnGZDmL
 2+3a75DKJXigxzSP1HQUIXSRK7ldgLO87dha6nj7gjkD+svTRtZfV4xAliObWbKFWwWt
 qF3bymuclLj0iU7eb8fmQDqPAXx21HuvR7rT946OjVPHj4dvDeDkNC2Jvsz/YbzBrvoF
 vrYRU5Cbcbd3oVAtxKOfYd7yczTwMaM0xujs5EuJJJh+V5xVuzvY9LPIVi5kUZ1Wrde2
 ELHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346517; x=1797951317;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WMTpHAB6gV9RnM2jnfhy7NSZePbgXD6174edILBaeVc=;
 b=Z8Ciy9xmg8Lkl2JK8Wx2w3vKdmZzq43Nojb3feqOOKp9T+M3ay21x3k+QinmiJjjTc
 v6mRWkE2d2bFKwUBzvEIOfsmndR2mIwTZ4dQnY6HMZOND9ON8lBxXHyb6er0bWUfrdb3
 H9Qbn3iUgy3m2zRP39WPMG0EWMgpM/udew322a5g/Ijg5P5fWg6B7GYpIEVicIKqcfBv
 vLKC4jiQsysnLB3mJizjBcOeI1xAOKmW4Q/zuT9rtd0BHeZsg/6+xPViHFHgzs/sGyfs
 nX4n5tbbeWUhFpKYzu4oYqFtxsTmpTUFdTL4MpoMblSi1pPf9euGqi0dEyJelRCZVj6i
 2DhA==
X-Gm-Message-State: AB4q+uGx7s2JZ3OqVddCnkQqueeSJKcUvVxINEzP3fGLmYln24ZyROzi
 qHG+3hXkupTL16aOhxRgoejWxAG+GC4MEjXMXTMX9h9PLsgUJznVAk5OjOzI9htl
X-Gm-Gg: AZFdTZdtEVmRFwBzWbWOK9+tyUT6T5Oh5xD69uwQk0vrUrZ8wHs+GXsBA6u11J50num
 V2X7VTwpbMB6N2fG0vyMt6F9D304oKuMCN15jy22lQ3ebJbHqTfxSqAktJth0iAiQ0HLTtFJxJk
 W8IcMrEE8c5xUNYkbmCZHm29HfdEj75pRhTr16SuBCRMtttYz+Ep9olo/JIqZvubsh99km8Fso4
 13T2dVY3bcHl7S3rfyqdXCbARRXCopbtDfC2tdVvHa09DD5byWaT0uWh5kA+kTmVBGcYlkHJ8mA
 N3wDBcbz4N0kH+lW4wYgOXFX8Jfo/epuXylAwi7ay+V5WqheEOFE7VIjo0O/SB/clBZAkYoRjPj
 +V/NMbpWncQpBTOfvNWRnF0g3psfq542NujkzNWDUSj/bLzbymyFjyQsKxWJNBSc3/sT3sqjQdm
 zMpE2unvXjYcrlgEZDlSlmGNky78Kz8fWekWsAfpaR2+c5T8gpHMsE2trfLT4tJYPv4I3n0g/EO
 zHRkzXDnoazdjyvZulk9xowriNMPN+1wBZbZ2anWOyvB3Sc/lvL13J80UQoCG8+ktSAcjsOIAu3
 CosjZAqakod5e6P7KeeJXmEgmwyuXPnCFFvtyfIa3Q==
X-Received: by 2002:a17:90b:4987:b0:3ac:9e76:aa97 with SMTP id
 98e67ed59e1d1-3b8e9d2be69mr8390663a91.6.1797346517197; 
 Tue, 15 Dec 2026 06:55:17 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351ee680sm4634853a91.9.2026.12.15.06.55.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:55:16 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 2/2] linux-user: check mremap's new_size against the host page
 size too
Date: Tue, 15 Dec 2026 14:55:10 +0000
Message-ID: <20261215145511.1169613-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215145511.1169613-1-takano32@gmail.com>
References: <20261215145511.1169613-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=takano32@gmail.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The new_size check rounds to the target page size.  On a host whose page
is larger than the guest's, a new_size below the host page size still
rounds to 0 there and the zero length reaches mmap_find_vma() again.

Round to the host page size in the same check.

AI-used-for: code
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/mmap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index a3d71fdd0a7..985e762ec16 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -1114,7 +1114,8 @@ abi_long target_mremap(abi_ulong old_addr, abi_ulong old_size,
     int prot;
     void *host_addr;
 
-    if (TARGET_PAGE_ALIGN(new_size) == 0) {
+    if (ROUND_UP(TARGET_PAGE_ALIGN(new_size),
+                 qemu_real_host_page_size()) == 0) {
         errno = EINVAL;
         return -1;
     }
-- 
2.53.0


