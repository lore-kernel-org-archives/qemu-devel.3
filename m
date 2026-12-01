Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818E0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=bRl/o+E2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQLH-00052E-3S; Tue, 01 Dec 2026 11:04:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJh-0008Ot-HK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:53 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJf-0005rg-HY
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:53 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f0634667aaso47435535ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140970; x=1796745770; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ivKiv9DqMZFekBpthUI9ISFjyQxOPUW4lhvTiaCmB4Y=;
 b=bRl/o+E2/yBlTa5Lfc1YDJLFRP1VQGLLGmkXJHGAFwVqxJDA/v0l0MkCTjTDaALuOC
 ziZbvzJf8AFjQmDcfY0UZQUOr6zNBAisXRs8mHeZNGsQRzpZMHTh42M1ze3D4gLdQIsY
 Ucie8Nklj+yxk9oFVlDVXLerlhLrxrvsQDQwnyX5/V6XqGjbHV2EdYrRS3ZQy1u1pyzr
 Jbwb3nT3LyzdydDc31Ao+eqsQdN+Jsx85Ubdv53n4nwAq18PZdoANLxRttWaBcs+izkp
 3i7D83+Lo8ZdWkHSiocxgoYpnmMSxlV8yxfWH8tMtjOeIgm4X/dW8jkCQgapQlpHOVNY
 o5bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140970; x=1796745770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ivKiv9DqMZFekBpthUI9ISFjyQxOPUW4lhvTiaCmB4Y=;
 b=RzdPiiprvVX8UudIeUf0jx15ABDMr2Fvo9cs2pM/TH92isZl+NiAUVw7cRbBiCj2CS
 Is+1y9jN9b4W3VIrhw9/FytGpThDbS0jULvBVyoM8RXZvOf2BV5vhVesBndGfqRxibQl
 6aFU5l1AlPwElttEjoYpBd9Bx5+HMUOh8uvGKOhYWcKa8alMkPnH6jnUlxKyY9Nkj7sR
 cJB7a/pkgcnkgUzGt+ysaYMKvyA+GvQ9cNwiW00a3gbqQELYheMkxS506GoOMIOMBuhs
 T2zj8xhBfZ35fz1+FMuZn1QVcifknwfLpCbqzvHgUaZud+Mqt2D/Vp+MDkcLg7nvYBaM
 X2og==
X-Gm-Message-State: APuU4Z+2cd3xbrYahNOX2TrZzKyW7JWASkmMnOAfSMKVeTXiTpTF35lV
 DGhDTB+5pWSBUor+TR1iMKzspUgmj7eSQk6d99y7NPes9bC9nLhzH9hllbmUfS4ZbV7V3I80aDB
 /Rssfh5DS/WUy/+4oAY//zDnn7cT5TLdeqxvbv6T4mlC/iIF/yWQf1P+XKG/o49tTBF5bnd/569
 BY1pugTBlTA7IyfyQ92MjKgGna61AnxSrN6+XFN4k=
X-Gm-Gg: AZFdTZdQG8CocP2pP4ZNQPOCxJ/6c/a5hhU6mS9SN27rKqhCWqZv44xXPZbEHIAA5XB
 noLi+p8XHB2W5szOt8DnQxbAQ/m/B7LMle9sqWXTv70Ierf8+odeX+nXXucVDDSvD94d4qEqttQ
 GUUXyt3tnpU8HML0AmXbCg6HSVQ/vkvcmZOYUSi8yI7MlYrUt2z202P6vLI7dQ3dGpJyKGHD/D9
 nqWq3zTvtRklyp6/azycpxz2KhXn2NQs349QdEZO2UaLyy7QQ1XNwz0Ok7y8vvL/73Vt4+D5iwG
 LNrCYxhgcVSMTV8TVcdZev7lZlYIHaek3gFcUfQnWVY58JpvvSuvb3/RP1IkyutBDM72rvyMW+R
 +2AwkBpSokVhBU8zMy5FaBNVQ61wmvXwdOS3J8tpvRExooZ9KmxnVyqC2cwmSP3KM3zkcgcJRoO
 sN0nOAtZJjwWR0l0jAJ/dJTRiU/fT3rjBXsnvtNUHp80ZDj5AU6gUaGSZinVf7UPZ+VwfVxIxWR
 suSkZwsmQ13ykrv4TeosEK4kQJ1tkq1+uwS/ptX1Q4mps5sZbeZu6krDLxuScpnuw3s8whhnInf
 vzV50j/HKYyzbdluS2K/dXy0kIIW802GgDobWXu1Vt2ifMhs39FkhhmZNCYlC4sVIsO/91m9YUT
 ywHpw0ctJZH081bcikgi+gPjDF/sxZGSNloLSWOeu1sROy7e/TcPxcusJktZt7oP96DNlCpFIpm
 Ry2i06rVwqSKRwnQ==
X-Received: by 2002:a17:902:ec8b:b0:2ed:662:e485 with SMTP id
 d9443c01a7336-2f03efa420fmr262541785ad.2.1796140969902; 
 Tue, 01 Dec 2026 08:02:49 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:49 -0800 (PST)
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
Subject: [PATCH v1 32/38] target/riscv: rvv: Implement Zvfqwbdota8f
 instructions
Date: Wed,  2 Dec 2026 00:00:52 +0800
Message-ID: <20261201160100.1911581-33-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62b.google.com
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

Support the Zvfqwbdota8f OCP FP8 batched dot-product instructions.
These instructions perform 8 parallel dot products between OCP FP8 vectors,
accumulating into FP32 elements.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/helper.h                       |  4 ++++
 target/riscv/insn32.decode                  |  4 ++++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 13 +++++++++++++
 target/riscv/tcg/vector_helper.c            |  4 +++-
 4 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index a486f1b77fb..e0dbf60b3aa 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -1409,6 +1409,10 @@ DEF_HELPER_7(vqwbdotas_vv_h, void, ptr, ptr, ptr, ptr, i32, env, i32)
 /* Zvfwbdota16bf - BF16 batched dot product */
 DEF_HELPER_7(vfwbdota_vv, void, ptr, ptr, ptr, ptr, i32, env, i32)
 
+/* Zvfqwbdota8f - OCP FP8 batched dot product */
+DEF_HELPER_7(vfqwbdota_vv, void, ptr, ptr, ptr, ptr, i32, env, i32)
+DEF_HELPER_7(vfqwbdota_alt_vv, void, ptr, ptr, ptr, ptr, i32, env, i32)
+
 /* SiFive Custom int8 Matrix-Multiply */
 DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
 DEF_HELPER_5(sf_vqmacc_4x8x4, void, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index 00ed64b73fd..48597915f7b 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -1108,6 +1108,10 @@ vfwdota_vv  100100 . ..... ..... 001 ..... 1110111 @r_vm
 # *** Zvfwbdota16bf BF16 Batched Dot-Product Extension ***
 vfwbdota_vv 101100 . ..... ..... 001 ..... 1110111 @r_vm
 
+# *** Zvfqwbdota8f OCP FP8 Batched Dot-Product Extension ***
+vfqwbdota_vv     101110 . ..... ..... 001 ..... 1110111 @r_vm
+vfqwbdota_alt_vv 101111 . ..... ..... 001 ..... 1110111 @r_vm
+
 # *** Zvfqwdota8f OCP FP8 Dot-Product Extension ***
 vfqwdota_vv     100110 . ..... ..... 001 ..... 1110111 @r_vm
 vfqwdota_alt_vv 100111 . ..... ..... 001 ..... 1110111 @r_vm
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 4eb12f62d4b..6f8f283fc16 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -4314,3 +4314,16 @@ static bool vext_vfwbdota_check(DisasContext *s, arg_rmrr * a)
 }
 
 GEN_ZVBDOTA_FP_TRANS(vfwbdota_vv, vext_vfwbdota_check, MO_32)
+
+/* Zvfqwbdota8f - OCP FP8 batched dot-product extension */
+static bool vext_vfqwbdota_check(DisasContext *s, arg_rmrr * a)
+{
+    int32_t sew = s->sew;
+    int32_t vd_eew = sew + 2;
+    return s->mstatus_fs != EXT_STATUS_DISABLED &&
+           vext_zvbdota_base_check(s, a, vd_eew) &&
+           (s->cfg_ptr->ext_zvfqwbdota8f && sew == MO_8);
+}
+
+GEN_ZVBDOTA_FP_TRANS(vfqwbdota_vv, vext_vfqwbdota_check, MO_32)
+GEN_ZVBDOTA_FP_TRANS(vfqwbdota_alt_vv, vext_vfqwbdota_check, MO_32)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 40da1e43546..5210fb5d3c0 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -6182,7 +6182,7 @@ GEN_VEXT_ZVDOTA_FP(vfqwdota_vv, do_dota_e4m3)
 GEN_VEXT_ZVDOTA_FP(vfqwdota_alt_vv, do_dota_e5m2)
 
 /*
- * Zvfwbdota16bf - BF16 batched dot product
+ * Zvfwbdota16bf/Zvfqwbdota8f - BF16/OFP8 batched dot product
  */
 #define GEN_VEXT_ZVBDOTA_FP(NAME, OP)                                \
 void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,          \
@@ -6192,3 +6192,5 @@ void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,          \
 }
 
 GEN_VEXT_ZVBDOTA_FP(vfwbdota_vv, do_dota_bf16)
+GEN_VEXT_ZVBDOTA_FP(vfqwbdota_vv, do_dota_e4m3)
+GEN_VEXT_ZVBDOTA_FP(vfqwbdota_alt_vv, do_dota_e5m2)
-- 
2.43.0


