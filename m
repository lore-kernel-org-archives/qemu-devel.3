Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080A6606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcPX8N+S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaVca-0004kB-Av; Mon, 07 Dec 2026 05:07:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergeev0xef@gmail.com>)
 id 1xaVcS-0004ju-Uj
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:06:54 -0500
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sergeev0xef@gmail.com>)
 id 1xaVcO-0003Fc-Py
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:06:52 -0500
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3b01c2f2a9eso7955871fa.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 02:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796638006; x=1797242806; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KGyVJNWMzeeeGNoIQxIqHGVBINUxrAMKJRpqLp3fCG0=;
 b=HcPX8N+SSEsprrmOGAmF598C7Mgbp9dDubaC3HVI55IPtmkVWSP2ZdeX32CrmowvT9
 P4p5wM+ogj9YxN8b1URnvUusKmF2u3m45Kljn50KnOFj5v+yzV9ojdVb9vvUbWIwG2Yu
 fMcn6aWHZXPKStRjtEaraayAxLHT2PmpGkNaR8P44dnKihUm23sv0W7EhONxV/9IQdUf
 RjI9cxFVGUJ7LdXEQJSYYvrJGUpqs+CooXItmNzLQ7Xl9o6jzcvxcbuJDNeteowLg8Qg
 bpr5E67ehQTPgE9tT7I3MYPG0AYYQqqDMSs3Vz1lR80jChD8JK6hVgdx9/e6jm+xhZNz
 eKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796638006; x=1797242806;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KGyVJNWMzeeeGNoIQxIqHGVBINUxrAMKJRpqLp3fCG0=;
 b=qtfW6BnVTef4Oj+FPUR4DNZQduS6KcIHjs1/HHSbtKK38MYdmWVzsJWm3OCVRHash+
 dod0o/qJIrbT1q4zRXkM7lWCPQInUtTNMTDe15515InmtZO/KCO9Ocm6RI3nRlylr//j
 c3LImMvSGVPpqQUUHW2ese2wIY3gYf1sTh5y07HerHHX52rRoztfUJ3RO3zZGtkGorif
 23hq6Kb0Tzk2TtzQlnJLZyzPAocUU8V0rdBIs5PcuQgZpfoQsHuPYHLaD2VAzsQnx+UZ
 waNIZz22vP/Wfh/dbfZPUZzRKuqvj84Ocf91rMHf+W8iIK9fjiaCfdFURtJ4cpdpqn7g
 an6Q==
X-Gm-Message-State: AB4q+uGRkfBkOY3uAADab4DwU8d+t1T5azcajU2iwIoIZ3gcf6eeCD6z
 rB13AO8ecGtUtZ4Ubg1AS+LITT9OwCZXUjTSHiyxKgBjM49FUwX3NKfUi/G8Fco2
X-Gm-Gg: AZFdTZdNaCXWO75MlmLmvTs5vwI6U2eoBbuZ6Lzlf9P3xyLmqWaL/1v6tA1UU7109Lh
 XKv/6UnhuttOImzTJRJr29P0UZXAvh98qY/bK6s7q/caBL/jDPrxVfxZHGb6UzMwrn5oRLY9AiO
 aBoWiJj5o9YCDEWBk5PDJfCkuJkSNQzO63FCWT70rtd4S7pj1Moko8HGnUugY3e2Fau9xQPA5Da
 9hhzqv3uy8Kfmzebl2Glx290xYh8rZaPyRW+Jr0tkXoE7fYPwcVFMjOHGJlBg+K9QixAkuU/ul2
 PU/HJKNApZGQ8G+97B3KwBj0iAELR1VRRIQW71cbHLmFGJjLknS0OelZHan/VisA24C64m9Tw1V
 Fr17YXj2rH+oTBCCRlY/3YdgIyk/t0A1/LQVPveEUqApBk8QYF6icwwYZBHirl/PdjbYCDRiyGn
 O8blWI3NU5UGJVRc99aLvqamHnB/TZ/cnR3AoXwbRRWXa/BPyUIt6Hn9nxknbta3K+//Yqt7+No
 mM8/ZrWc1b7gSi2WgVa3dBlfKgNwXfqxEy/mMQEV4xbJyk1h0/E/VXSrWpih1136+0tHl/UOS9s
 Jm1twqn8iM66btxDQa4OgY1+
X-Received: by 2002:a05:651c:31c4:b0:3b0:2b04:e3ef with SMTP id
 38308e7fff4ca-3b02b051bbemr5029121fa.0.1796638005528; 
 Mon, 07 Dec 2026 02:06:45 -0800 (PST)
Received: from NB-8855 ([188.243.71.210]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b02cb36009sm4111401fa.27.2026.12.07.02.06.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 02:06:45 -0800 (PST)
From: Aleksandr Sergeev <sergeev0xef@gmail.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org, pbonzini@redhat.com,
 Aleksandr Sergeev <sergeev0xef@gmail.com>
Subject: [PATCH] accel/tcg/cpu-exec.c: Wake up gdb client after WFI
Date: Mon,  7 Dec 2026 13:06:40 +0300
Message-ID: <20261207100641.88850-1-sergeev0xef@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=sergeev0xef@gmail.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In TCG there is a logic to wake up gdb client
after each TB executed if single-step mode enabled.
But when executing wfi we won't reach that logic,
cz long jump is performed. So after executing wfi
gdb client is not woken up, and the next instruction is missed.

Furthermore, wfi sets `cpu->exception_index = EXCP_HLT`,
so we cannot set `cpu->exception_index = EXCP_DEBUG` as we usually do.

The desired behavior would be:
1. Perform wfi as is
2. Wait for hart to wake up (`cpu->halted = 0`)
3. Wake up gdb client

So let's modify `cpu_handle_exception()`. If we handle EXCP_HLT,
and single-step mode is enabled, instead of clearing `cpu->exception_index`
we schedule EXCP_DEBUG

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4794
Signed-off-by: Aleksandr Sergeev <sergeev0xef@gmail.com>
---
 accel/tcg/cpu-exec.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 4497701486..7945d3ab91 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -715,6 +715,16 @@ static inline bool cpu_handle_exception(CPUState *cpu, int *excp)
             cpu_handle_debug_exception(cpu);
         }
         cpu->exception_index = -1;
+
+        if (*excp == EXCP_HLT && unlikely(cpu_single_stepping(cpu))) {
+            /*
+             * After processing the halt, ensure an EXCP_DEBUG is
+             * raised when single-stepping so that GDB doesn't miss the
+             * next instruction.
+             */
+            cpu->exception_index = EXCP_DEBUG;
+        }
+
         return true;
     }
 
-- 
2.55.0


