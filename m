Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126ED606A32A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=P/xiMZ2m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQKi-0002Tk-AQ; Tue, 01 Dec 2026 11:03:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJk-0008UW-17
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:56 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJi-00066v-Cf
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:55 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so70435085ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140973; x=1796745773; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g1YBVnRGa9Ulg26vsbF/VDxqDWY8MVK4/hn8AWmMwVk=;
 b=P/xiMZ2mUjnbSfJGhD6OJH0AinIgp9Mq0urfQBTFyxp0eq4D1/oQJUcL6bZLDxRDOu
 JSd1mvXtAGfsbOY7mQyQDTIVw/JK9IayQ1h2BzKnrqOMtVNqRDcJ5YIx/e1IEGTJo3Ce
 4A/tP/mgfAMXGjW1WlimeeuTS7OrMXk4YKMC9tZIIepD3lUhcwENMCzSykmbxLA6jUyJ
 f/vTPsCm7r+zz5qbZ/7Y932neV8ACjGKJO69Gt8ZgX/j6D/nrqIvU1ZyJ2AdLKaQUZHZ
 1F+AEmFGJutVNT7cVW9MNySLiUlYykxJgrBlXZgaMrzD5utSGHi7vamNy9aXltRub9bx
 DZuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140973; x=1796745773;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g1YBVnRGa9Ulg26vsbF/VDxqDWY8MVK4/hn8AWmMwVk=;
 b=pdOi7nlVekWEM041mfCBl/6y/UTYde55aPBCKkzbG68do2uI/7mjKEbmxgYIujQVvf
 7+Gxw6MzHbDM7UDgZy9DA796DqDaZvQ5v2y4WpnPDYfAOk2T9tgzMOs3zRsxXZmUfaPG
 NiM2v6hquNvfuEvE4juAPI4D9Fjmjbu2vkldJekPUewDHO85UUBzHQLYotocRBHs8GFC
 zmHXlT/ePWX/OIRUPyvSZidRF7qYt+sUrhXw1LXc3z6UcvelzAjJjBJttv6w2E3RZPbE
 GgHbE/+668iQIu7Zsfm8vOvw41TQfosxLMFHArjCbTZtzAyee3xNvzBXAJXhzWBEPRWh
 JlRw==
X-Gm-Message-State: APuU4Z8JOrxwDF5uCn6N/ONVENMca2NFM9vWj1WQEijZKmChxU1AjmR5
 9luFev6DNlVCXk3B734Di9j1N7ACdIdTYrqh2PTFQZJMdD8mLcdLBWuvM/gl7oS4Ov4xTB77zh8
 pVh83rB44R+WOVU0IJYRy9W1o7ylcZyrZQAkxEL1YKgEg9tpnkYCle1uGgEBkLkDaYkkAN4eNY5
 xEm7IHqlqysq8vfWSbEIZ+d5zAv12DzU/LmlTQY7A=
X-Gm-Gg: AZFdTZdCsI32eBkl5RAn5P8KXHX2JXQxuOx7+i6FDJ/hxB5LYjamz9svUF3LInRiLiV
 gAqgts3XWK/6moQKZGWeOjDkXOhEg5u97BmCWgAI+8tE6bIfj00Y8LBxAk2cHrGrPdtFGkwP0uf
 hMBfJAbpJuWFNKXeGSVvb4kKpRMaMHU8MWdfF4VznsimjKmDBa0xNe+RP9b/AULxCxhoXMNVMzs
 +Vi4FlLJD3n5OiqEQ92wptnFRtcYuvioYIAbDzytU8c2GDfaKpOLMbISPC4wykCqS0FAGPgph4n
 HdHXgku5t/oUs61aJn8JEjDMgu3iPrGPlZIbmPeqd79xryg81V1Q56xHzyzldBNeziRRHEcunK6
 WcU0n+76xGguW4kjuD2e1xgQ6MBKGSkZuNU26zTN6m2N0fMNepxnzWeRxB1wY3mHz4jcrpLIpWP
 Cw4cskcbiz+kR2HB39X10/MOlDJJd/JzqdRBm5WevXaS/THb9B6bV6b654DmuunedncPEwYrNjQ
 5ep8Q+h97IyboMxx1jxruoYjuDNvHstPCLI/BLmxh97GSVcm5vtWJdRGzii9w/fgMSBwJs6eDtL
 rrR+Qu7K/gyIT/Cd2ZvywnyZgjFmMLXsaEbj8f0IVf7yG3+vlxP1zP/aSkzV4LRRbfIZPquGr3i
 BEZD4lLbye1+C4gWqrVDRu3RQDDVqjMM+KOvlF+fLI43u/B7ARw8MUJh7VxjxZjdMc5Xb3fxgw+
 tAYzOsqzsX/n2o3ZEvXBb37EqT4sJg885QcLI=
X-Received: by 2002:a17:902:ce0c:b0:2f0:51c5:f20b with SMTP id
 d9443c01a7336-2f051c600e2mr310775685ad.49.1796140972791; 
 Tue, 01 Dec 2026 08:02:52 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:52 -0800 (PST)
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
Subject: [PATCH v1 33/38] disas/riscv: Support Zvfqwbdota8f extension
Date: Wed,  2 Dec 2026 00:00:53 +0800
Message-ID: <20261201160100.1911581-34-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x634.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds support to disassemble Zvfqwbdota8f instructions.
- vfqwbdota.vv
- vfqwbdota.alt.vv

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 3 +++
 disas/riscv.c        | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index b24ffb45d8e..58f6ddac35a 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -583,6 +583,9 @@ OP(vfnmsac_vf, "vfnmsac.vf", rv_codec_v_r, rv_fmt_vd_fs1_vs2_vm)
 OP(vfnmsac_vv, "vfnmsac.vv", rv_codec_v_r, rv_fmt_vd_vs1_vs2_vm)
 OP(vfnmsub_vf, "vfnmsub.vf", rv_codec_v_r, rv_fmt_vd_fs1_vs2_vm)
 OP(vfnmsub_vv, "vfnmsub.vv", rv_codec_v_r, rv_fmt_vd_vs1_vs2_vm)
+OP(vfqwbdota_alt_vv, "vfqwbdota.alt.vv", rv_codec_v_r_ci,
+   rv_fmt_vd_vs2_vs1_ci_vm)
+OP(vfqwbdota_vv, "vfqwbdota.vv", rv_codec_v_r_ci, rv_fmt_vd_vs2_vs1_ci_vm)
 OP(vfqwdota_alt_vv, "vfqwdota.alt.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vfqwdota_vv, "vfqwdota.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vfrdiv_vf, "vfrdiv.vf", rv_codec_v_r, rv_fmt_vd_vs2_fs1_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index af41c2204f5..a124cbb4bbe 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2648,6 +2648,8 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                 case 38: return &op_vfqwdota_vv;
                 case 39: return &op_vfqwdota_alt_vv;
                 case 44: return &op_vfwbdota_vv;
+                case 46: return &op_vfqwbdota_vv;
+                case 47: return &op_vfqwbdota_alt_vv;
                 }
             }
             if (((inst >> 25) & 1) == 1 && ((inst >> 12) & 0b111) == 2) {
-- 
2.43.0


