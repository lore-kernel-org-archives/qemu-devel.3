Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5D1606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPIHj719
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9N-0004jB-HC; Mon, 21 Dec 2026 19:54:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8z-0004fe-Og
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:23 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8x-0000vg-Cd
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:21 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f72cbf9d45so2261875ad.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900858; x=1798505658; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gsLjwI6OE8y1lwdvT2XG/crhD3QTjGSIdnOfPtgMkvA=;
 b=kPIHj719wNRd7asq3N9Rn5aMBt9DIcgesHlaEWif7GZpC+mURHh6ut4d2vaYZqyIzu
 6eD6NST/Qgh7swqLuVGWJ05LbKS1xMhn4Fj53VotsFckmHYCqonBCYyATTwt1+WCPdhL
 dJs/52NFfW1yEbGRS+qpG2Ng5Uj4lb4uRIqlXa8EaOrVo3gbkn7qJiuLOUpIyV2Fcloz
 J/SvB/7/6uY1XnPNtFL4N0/25mPaLzul6lcXGbwM7eRm+X/RnnpjtNz5TewbHqCf6FFW
 HlR48ReGwiowPqKza8tCg5OrwNZdQjx5YC74n7opbVaM7lrFDievvM5/GXqXkbIMhVsB
 3I5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900858; x=1798505658;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gsLjwI6OE8y1lwdvT2XG/crhD3QTjGSIdnOfPtgMkvA=;
 b=nFXbi+KumE228uUQqIgHiStRkBNQqsJpd767B/6q2Vwt3sMtbQxmUg6cWDx2nE4woE
 p8GV739C12CoBz/6GtcLMpSxyfGXabvPEU566jL4cFfc8uIh1mJnl+ZHxn8f5m9yTnl2
 P9ezcpAEYnWW6ziy6IKyXf3O8p7b5HPX5yo4tGvlEchxQn1O3XWE3Vp22+JjjI+86uoS
 AVJdXgC0vz7b+a19Wws98FlFsq072zGQtMl0AOlf31Kvbi6ZaiGBsbUYNkf8X8eNtKe0
 VPbfiQqcBwz7iFF2cZj2Ehsmcn5iHcErDcMZyBA/HsjzSd7R5pT6I59osufISoU7uIaj
 llTA==
X-Gm-Message-State: AB4q+uGrYxQNzttc7dF3cSucAmPO8gqYOVyZjSzqCvE/mxu514vLLeHC
 cjZb50gADBtIZ283TpFEhXm/j9h85ylfNwXqRphv1vv2kjWFVxc8H/s2Y2vS+4j1
X-Gm-Gg: AZFdTZdIE0CwBlbvQdeKcOIdimoWGdmBfJcI0H8PlydIHbHFojfoI0d2m/llZrm4yu0
 nwRKYmL50AGNpqcEjOA9tXjWjQmhZSUTYk0KbmPNkLllXczBn+7yTUn+JD3U12XgVPPall8R4gk
 0sznUdDSJ+X3I6QtD1UWTCRjf1I0JFY/UD5a0MY5tfH/bPJUF4Fe0mSICxb1fVWvhidJqf3m31M
 HdgnqG6rvIysNe81kxQqUCkwfDNGvxzGBEyjYgPUpwI2KxInMa6UfI/Zk/Nv9Tmg3PpXDHoRXsr
 BISVWXDC3vnzyfdZoxMuWzU155ho/g9ctXtWJUj3wmqsLujwwOUQJms7KoQZub2TYo7fYDmiozw
 eFDeHEtP6Ogn7EpewMl02ZjHPjh8iPp80UGaIHYYfdgnaXqopbIfv0UeBjjIXZAlJeZ59TsYSL4
 TYZiENwz27NQxUkqgqe5j6wA6anaf8ohiDonvFABvbIFWLFAi+L/tHyy0fwFUsKLyByM5xBH9zE
 +oSt8BumBiZAYrfYSlACDacqjo9rSoXVtcEwDDZCMQV9OHmbizqRGO438gaaL0twFRgq3a8dmqC
 5HZkGTMgGkoia2ugYPENDcMljjwsMURYyVWoTU3QYSeHe3f5zLmphnPRoe+bsm1VI684
X-Received: by 2002:a17:903:2b03:b0:2f7:645d:d0ca with SMTP id
 d9443c01a7336-2f77214aa64mr2274565ad.48.1797900857941; 
 Mon, 21 Dec 2026 16:54:17 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:17 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PULL 15/91] hw/riscv/virt: only describe PLIC contexts that exist
Date: Tue, 22 Dec 2026 10:50:06 +1000
Message-ID: <20261222005122.284896-16-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=alistair23@gmail.com; helo=mail-pl1-x62f.google.com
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

From: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>

The PLIC device is created from the topology string built by
riscv_plic_hart_config_string(), which gives a hart a supervisor context
only if that hart actually has supervisor mode.  The device tree, in
contrast, lists a machine and a supervisor context for every hart,
unconditionally.

The two have disagreed since commit 7d10ff8a4d ("hw/riscv: virt: Use the
PLIC config helper function") taught the device about harts without
S-mode and left the device tree behind.  Boot with

    -cpu rv64,s=false,u=false -smp 4

and the PLIC implements four contexts while the device tree advertises
eight.  Contexts are numbered by their position in 'interrupts-extended',
so a guest that takes its context number from the property gets it wrong
for every hart but the first: hart 1 drives the context of hart 2, and
the upper harts address contexts the PLIC never created.  This is what an
M-mode kernel on the virt machine runs into.

Emit the supervisor entry only for the harts that have supervisor mode.
The KVM case then becomes the same rule, not a separate one: its harts
have no M-mode and always have supervisor mode, so the common loop
describes the single supervisor context per hart that it used to spell
out on its own.

Fixes: 7d10ff8a4de7 ("hw/riscv: virt: Use the PLIC config helper function")
Signed-off-by: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Message-ID: <299b4ab6843fb4655355b449359eb38f717af445.1792700406.git.ralf@vmexit.de>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/riscv/virt.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index dceb3ff55e17..01058ab425fb 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -162,23 +162,19 @@ static void create_fdt_socket_plic(RISCVVirtState *s,
 
     plic_name = g_strdup_printf("/soc/interrupt-controller@%lx", plic_addr);
 
-    if (kvm_enabled()) {
-        cells_length = s->soc[socket].num_harts * 2;
-        plic_cells = g_new0(uint32_t, cells_length);
-
-        for (cpu = 0; cpu < s->soc[socket].num_harts; cpu++) {
-            plic_cells[cpu * 2 + 0] = cpu_to_be32(intc_phandles[cpu]);
-            plic_cells[cpu * 2 + 1] = cpu_to_be32(IRQ_S_EXT);
+    plic_cells = g_new0(uint32_t,
+                        s->soc[socket].num_harts * (kvm_enabled() ? 2 : 4));
+    cells_length = 0;
+
+    for (cpu = 0; cpu < s->soc[socket].num_harts; cpu++) {
+        if (!kvm_enabled()) {
+            plic_cells[cells_length++] = cpu_to_be32(intc_phandles[cpu]);
+            plic_cells[cells_length++] = cpu_to_be32(IRQ_M_EXT);
         }
-   } else {
-        cells_length = s->soc[socket].num_harts * 4;
-        plic_cells = g_new0(uint32_t, cells_length);
-
-        for (cpu = 0; cpu < s->soc[socket].num_harts; cpu++) {
-            plic_cells[cpu * 4 + 0] = cpu_to_be32(intc_phandles[cpu]);
-            plic_cells[cpu * 4 + 1] = cpu_to_be32(IRQ_M_EXT);
-            plic_cells[cpu * 4 + 2] = cpu_to_be32(intc_phandles[cpu]);
-            plic_cells[cpu * 4 + 3] = cpu_to_be32(IRQ_S_EXT);
+
+        if (riscv_cpu_has_supervisor_mode(&s->soc[socket].harts[cpu])) {
+            plic_cells[cells_length++] = cpu_to_be32(intc_phandles[cpu]);
+            plic_cells[cells_length++] = cpu_to_be32(IRQ_S_EXT);
         }
     }
 
-- 
2.56.1


