Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFD7606A32E
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=i4kQmYxE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQJ2-0007kM-Bp; Tue, 01 Dec 2026 11:02:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIy-0007dp-7q
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:08 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIw-0002Sj-Ix
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:07 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f020d0169eso59599735ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140925; x=1796745725; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fWZWQp5EaFQNi4LWnyMdA5e5aWYHm+kPBuhrQ/f2NLs=;
 b=i4kQmYxEx9occJ6vx675OCLKl4fnng6FRDLmRegVEE38yqsz7TaRO/KVzSiaP9r8cd
 doZHiVsR2GVMkTcxrYqYODiDgDoherhNdDwbLDPVUzKgOvcGni9EuvmPl8l47MQwwU43
 ppx0jiimw1FICvyD1KIO9ndovFwMKutLZR+UbFcZ6RJWpZIEX0eGzBtPagj716iFAl6A
 CRikF5XzI8zq6N847w3GVhfYUHpVm5srwCn9J/BINir1LWB8pV+ZvcNhalSbFGeCdELL
 OxUiP7XNAlEq2HCV4Sm4+YD8vY5smJY0j8JPz+4pufQVEN1EMffWenplqHousYOTySjn
 wMLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140925; x=1796745725;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fWZWQp5EaFQNi4LWnyMdA5e5aWYHm+kPBuhrQ/f2NLs=;
 b=fUTOD6f4KML4l7QfzuiK5EboQFk8hauKxB+4uOqgm90CJ3sWDhq/K+4kGSedg7aPkc
 nqWiJlc3XgLgV0DXj7xmx+whU8L/oKx8Gm4z6ndBBHi8Ew2zad2ivQs5Y5FkB396o0es
 lOcuS7pu1EX5CBzLLa97fzIr5ySjSg0Gs5nLu/mzdb20nIkbAR15GKb9mNMIZmRJBiBD
 aBGILoIoRE9Hi4gNoYtyHvew60evMiT/c7CH+CXroFDJG+ckXrwUtwt4A6pjdJXcdOJz
 5YnFP8WpCRQhb+euAinSWb8WeDWJ5U3lfKMrs/vkbldJ9jbEAcbhFXcXGgtHSMnKaNFz
 +Plw==
X-Gm-Message-State: APuU4Z+emU3q0l2GPCeanSFbXv36hHewBwGmJvNmuEFub9fZi9a+va00
 fvGiIPizfpfpQsjMwKOx1/1G6y+WRKv5HsEqdGRX+UVyveogSoCWFVvLHMsfbS4t3nZejKpW3ex
 CcCl5T1e1pbXO0f3zmMtklMi70JJKSUVM70ODlF0CIj7Sdfp8w6i28RXk80BEO0HKqxA740C3Xz
 rBVXjPK57MPJHhzh12xBjaJHxUMM2BSiwKRvAWXQ4=
X-Gm-Gg: AZFdTZdb5z2D4VhQ5u6J8crYmWn0vKj+rWEe60YkJibC9mqIeNAP/fyHl7Sqa7enIo1
 Zi3NEJAAWuO6WZNc/COcOxSwDTOgV36g3GmzRkY9NKnG7/RyRuyBohhYZyo2Hl1Zaz6cU4JR+cA
 KZCclbk92JhhJ6pH1MbKGFq9j2krDqOwJceyOpkc8TpauGX0/k5uS4u+xnMdsDvEnXyTIjqk11p
 n9K57vnYX6MPwLDfja1GShJGyUJG3oF6Tm9f5ng4+idinzWHdQjqKGC5TCwLjkmiW0OhDIvasDa
 UxhCIZ6BWe90rKOq9Dza6RfwkAYzkkFJip8q1ol2xDZPQxEGTLlxeZF6Pb1tcHz/kfcToQfJAZ5
 OM6qUAmeWgLiwqcoACeWKVMN5Tv7rwjKxRR+UKFIMuqPkWd9iBgpnR12OKBihpO/hclfWPWYuqY
 qjOFC4kbSJxHoIOvtzF0BGK7kxZr1vlhH3ur4Y/sDe6u7AGFLRrdN3xjVpj2lMjL1IzZdOLS0mM
 hevX6HUD9xPNySpaQvemyRzZBOfkBAKdVfHBGum30tSU0cwbwBTNPlsf1b8fd+Ttws/NbLquUXl
 s4kaxKX5zKV+m/tFyRvBpa3zt6hwmRd4ctQFV7tVQdKjbLY7DmHBrQ0nv1y3XmW9B4UbQ2BNTew
 CriyFtRhwpzHnYh788MG6JUqW5uRKiF70bQjo+MMACgGLpYdRdm6K06lPsYSANj+yVlvZuvVMzp
 CNyT3qcQ/vcl2uYQ==
X-Received: by 2002:a17:903:22c8:b0:2e2:dd98:59e8 with SMTP id
 d9443c01a7336-2f03ef59ce4mr372223475ad.3.1796140924851; 
 Tue, 01 Dec 2026 08:02:04 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:04 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>
Subject: [PATCH v1 18/38] disas/riscv: Support Zvfqwdota8f extension
Date: Wed,  2 Dec 2026 00:00:38 +0800
Message-ID: <20261201160100.1911581-19-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x635.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds support to disassemble Zvfqwdota8f instructions.
- vfqwdota.vv
- vfqwdota.alt.vv

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 2 ++
 disas/riscv.c        | 9 ++++++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index aeb9423f130..5ba29f52976 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -583,6 +583,8 @@ OP(vfnmsac_vf, "vfnmsac.vf", rv_codec_v_r, rv_fmt_vd_fs1_vs2_vm)
 OP(vfnmsac_vv, "vfnmsac.vv", rv_codec_v_r, rv_fmt_vd_vs1_vs2_vm)
 OP(vfnmsub_vf, "vfnmsub.vf", rv_codec_v_r, rv_fmt_vd_fs1_vs2_vm)
 OP(vfnmsub_vv, "vfnmsub.vv", rv_codec_v_r, rv_fmt_vd_vs1_vs2_vm)
+OP(vfqwdota_alt_vv, "vfqwdota.alt.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
+OP(vfqwdota_vv, "vfqwdota.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vfrdiv_vf, "vfrdiv.vf", rv_codec_v_r, rv_fmt_vd_vs2_fs1_vm)
 OP(vfrec7_v, "vfrec7.v", rv_codec_v_r, rv_fmt_vd_vs2)
 OP(vfredmax_vs, "vfredmax.vs", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index 62feb4c653e..0f609cc06b4 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2640,9 +2640,12 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                 case 39: return &op_vqwdotas_vv;
                 }
             }
-            if (((inst >> 12) & 0b111) == 1 &&
-                ((inst >> 26) & 0b111111) == 36) {
-                return &op_vfwdota_vv;
+            if (((inst >> 12) & 0b111) == 1) {
+                switch ((inst >> 26) & 0b111111) {
+                case 36: return &op_vfwdota_vv;
+                case 38: return &op_vfqwdota_vv;
+                case 39: return &op_vfqwdota_alt_vv;
+                }
             }
             if (((inst >> 25) & 1) == 1 && ((inst >> 12) & 0b111) == 2) {
                 switch ((inst >> 26) & 0b111111) {
-- 
2.43.0


