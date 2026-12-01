Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CD0606A692
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=LO3z/RkK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQIz-0007fm-Fx; Tue, 01 Dec 2026 11:02:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIf-0007Oc-EZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:51 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIZ-0000pI-J2
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:45 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f04b676219so64770305ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140902; x=1796745702; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RTDkk2f993gfq8ArQM4MXJT4sJhHOuVfjD1lVsm1Tw0=;
 b=LO3z/RkKhLSmn8aNgXt8LpzJb5IzuT1ChC582erjM5A5o/S3o53iL7eeSEXKWxcqdW
 IXvNyY7XxaSQLxxX/NyrE71UPxoIiwnn50W6m2HAdTBSSIjhGfQQtj8yzZzsc4d2KmL/
 NeVNHq751jCh8yH5zisGURiBNiciCTbNJmu6QO1hCWG9jklkMR/5Uoe45yp4tKuPc94G
 cFZ/udjD2MgyZIze9dPgDsKi8mqMIqwyfH9sAtEDK8YDpLPXPXTAMp8VuBoAcV+9Udha
 Ddj4oZ4wG1BeKcNCLWPExUi6R4C/FCNbOuxnwBpn5fLevdcqPZ+YlQwYO5frZQbyLI5r
 fRyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140902; x=1796745702;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RTDkk2f993gfq8ArQM4MXJT4sJhHOuVfjD1lVsm1Tw0=;
 b=kdkvyoujHVFSB8pZNV0MgmdGkPdWvcPlTWzJ8EEFMLlWh1+khSSuK7v/CTwmYBMvXH
 zptd0z7Wy76ZF6+8CfHYhSaUEbhHgvDWDCH9pxfdPYZBoePZtYitdD+x1CzTXXfVXvMu
 HksvMs41AP5wlaqPGwWvk38mTHZkFvuSimBb1f2YJe3LOgVS0xlTHu/1uTko+p05c28i
 /QKcXC0TkM9GFONkBbAJZUoXTKakH0DM+XQ/pgORf32piPrDIpvFPjO2OvOSyyQWe7p+
 OsqCn/2s+aGDcrsbHK/7dfA143wpIOoy2KP1nKMQamr8FbLPGNolMedMgHkFN2LTeQhS
 YqyA==
X-Gm-Message-State: APuU4Z9Kzqkpcx7qgqkl5HWCBIZZTfrqLAtwt/uSI3e41NGcqT8eDNCW
 7HxCg+ngits6tXz/aHPR2rPKnPrxATtuZS2XlJILNILn618bC3CFXigZkS76Lcv+MQFnP/BcGRS
 VyRwizRnp0YFDygV8yLNJBfU/dWrAwlXvT0zygDyZ2q2E/EjAP6264h/GiebSjpW0EFJ+7hZPjV
 4jlChfOpFVmi4RiGDwzM2TP716LrAl0TJSZQ6Ow14=
X-Gm-Gg: AZFdTZcSfRMYZh/tZmw5P11hFqaL/aZNcktYyC7nWFuZwpag3YUPHcVx9Nf9veaHJni
 7oF893IeHGWQL2yLV8oJ7r6tCCu3wsNlM+hRrMtcm7JxepF8sn3CZB2AxsgrXPbMeGMHMkBtlWS
 laAXlu9aWmTzyITJFLCw7oZLRE8OctfbMiLpD6vv+vf44elZoGj2ixrGg+DLjLQMvT/VuyZ5l86
 RLAbqUht2PACpX4vFeurUD1CFiVcTE6tcphRyRn/dQc7uEy9Rpik179azXmt053TCM7jMaOSYkj
 6cKOo7jY+naAtBvZ6dSnir2BY1Vn6RRivo/yrCKCMZftAh+F2Y+VVmeIxxmpODonINaRI4J4AF0
 uMEGHDzfnU44uN2FMMy2ogEjMA313zwViStYUXuW4SttqpMDFx66HJ8O+G23Lmk5Nebz91dd24D
 nhiIRQf8uKAmAz6+OwmMAtx4GdukSLmvYBHT3sDbkQetklNe75/+uQ67PqDiItzDSHrcmJXmblC
 l/TgijbDkJ+tYJgUTg24gs0QL/og7/iIvAQ+x9QO7rppXM3x0G6nQSJyIsXyc1ghCGJa6aO5JUg
 t/evXprqPxPWVppIRYUakuBChdVb0H5/DkTwiQf/xeCFYouZWPE2iMUgI62Dimhsj12+dkyAuS4
 b+pQf6v2Qjf7S2w5jXQ0FE7mktJ+UKJ509c/Bv6NSSiGy+iXcytzIiCzRQivVacpgMBW5/IWRYf
 KMMunuwuRSsAmH5A==
X-Received: by 2002:a17:903:3d06:b0:2e9:5ed2:c3a3 with SMTP id
 d9443c01a7336-2f03f188468mr386517335ad.37.1796140900429; 
 Tue, 01 Dec 2026 08:01:40 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:39 -0800 (PST)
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
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 10/38] target/riscv: rvv: Implement Zvqwdota16i instructions
Date: Wed,  2 Dec 2026 00:00:30 +0800
Message-ID: <20261201160100.1911581-11-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62c.google.com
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

Extend existing vqwdota* instructions to support both SEW=8
(Zvqwdota8i) and SEW=16 (Zvqwdota16i).

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/helper.h                       | 4 +++-
 target/riscv/insn32.decode                  | 2 +-
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 7 ++++---
 target/riscv/tcg/vector_helper.c            | 6 +++++-
 4 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index 54df39944e2..db3ff132fa5 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -1387,9 +1387,11 @@ DEF_HELPER_1(ssamoswap_disabled, void, env)
 /* Zalrsc SC write probe */
 DEF_HELPER_FLAGS_3(sc_probe_write, TCG_CALL_NO_WG, void, env, tl, tl)
 
-/* Zvqwdota8i - 8-bit integer dot product */
+/* Zvqwdota8i/Zvqwdota16i - 8/16-bit integer dot product */
 DEF_HELPER_6(vqwdotau_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vqwdotas_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
+DEF_HELPER_6(vqwdotau_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
+DEF_HELPER_6(vqwdotas_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
 
 /* SiFive Custom int8 Matrix-Multiply */
 DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index cc7d639ab73..b8a5d0567b1 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -1098,6 +1098,6 @@ vwabda_vx     111101 . ..... ..... 100 ..... 1010111 @r_vm
 vwabdau_vv    111110 . ..... ..... 000 ..... 1010111 @r_vm
 vwabdau_vx    111110 . ..... ..... 100 ..... 1010111 @r_vm
 
-# *** Zvqwdota8i 8-bit Integer Dot-Product Extension ***
+# *** Zvqwdota8i/Zvqwdota16i Integer Dot-Product Extension ***
 vqwdotau_vv  100110 . ..... ..... 000 ..... 1110111 @r_vm
 vqwdotas_vv  100111 . ..... ..... 000 ..... 1110111 @r_vm
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index b52b58a9e40..dc794d13b7a 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -4143,7 +4143,7 @@ GEN_ABD_OPIVX_WIDEN_TRANS(vwabdau_vx, vwabd_vx_check)
 static bool trans_##NAME(DisasContext *s, arg_rmrr *a)                       \
 {                                                                            \
     static gen_helper_gvec_4_ptr * const fns[2] = {                          \
-        gen_helper_##NAME##_b, NULL                                          \
+        gen_helper_##NAME##_b, gen_helper_##NAME##_h,                        \
     };                                                                       \
     if (CHECK(s, a)) {                                                       \
         return opivv_trans(a->rd, a->rs1, a->rs2, a->vm, fns[s->sew], s);    \
@@ -4165,12 +4165,13 @@ static bool vext_zvdota_base_check(DisasContext *s, arg_rmrr * a)
 }
 
 /*
- * Zvqwdota8i - 8-bit integer dot-product extension
+ * Zvqwdota8i/Zvqwdota16i - 8/16-bit integer dot-product extension
  */
 static bool vext_vqwdota_check(DisasContext *s, arg_rmrr *a)
 {
     return vext_zvdota_base_check(s, a) &&
-           (s->cfg_ptr->ext_zvqwdota8i && s->sew == MO_8);
+           ((s->cfg_ptr->ext_zvqwdota8i && s->sew == MO_8) ||
+            (s->cfg_ptr->ext_zvqwdota16i && s->sew == MO_16));
 }
 
 GEN_ZVDOTA_INT_TRANS(vqwdotau_vv, vext_vqwdota_check)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index f273c8b0264..936a9557b8b 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -6029,9 +6029,11 @@ static void do_##NAME(void *vd, void *v0, void *vs1, void *vs2,      \
 
 GEN_OP_DOTA_INT(dotau_b, 32, 8, uint8_t, H4, H1)
 GEN_OP_DOTA_INT(dotas_b, 32, 8, int8_t, H4, H1)
+GEN_OP_DOTA_INT(dotau_h, 64, 16, uint16_t, H8, H2)
+GEN_OP_DOTA_INT(dotas_h, 64, 16, int16_t, H8, H2)
 
 /*
- * Zvqwdota8i - 8-bit integer dot product
+ * Zvqwdota8i/Zvqwdota16i - 8/16-bit integer dot product
  */
 #define GEN_VEXT_ZVDOTA_INT(NAME, OP)                        \
 void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,  \
@@ -6042,3 +6044,5 @@ void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,  \
 
 GEN_VEXT_ZVDOTA_INT(vqwdotau_vv_b, do_dotau_b)
 GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_b, do_dotas_b)
+GEN_VEXT_ZVDOTA_INT(vqwdotau_vv_h, do_dotau_h)
+GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_h, do_dotas_h)
-- 
2.43.0


