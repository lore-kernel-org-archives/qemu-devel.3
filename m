Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49522606A6AC
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IVFHZAa0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UN37PzmA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZma-0007Za-8U; Fri, 18 Dec 2026 10:22:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <himanshu.chauhan@oss.qualcomm.com>)
 id 1xeZmY-0007YS-5z
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:22:06 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <himanshu.chauhan@oss.qualcomm.com>)
 id 1xeZmW-0003Tv-Hb
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:22:05 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIEcF6R3018475
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 15:22:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=kXgEaeX4AhT
 +Qmc81MKlfqoe0jAHPBr+K6NWUdMvzLQ=; b=IVFHZAa0F018aBL0Smuci9gudnW
 UG8qPQ5BnwkhiciGy6ldIKv92Cr0U9O54kDk/EnbKXLJMTM8tKrdyjkxqrm+/EXM
 QWyNOBIIjAvh/DZyfNNmUZ2gScFrDNZuwzvMQXuanIKuzo/Jy0rRYafKFsLKFkug
 tdykZ1eDaDrjHMnZr2LyR24LlMJvdMS0Yx/ZlLV1ycFhM2I5LGD2Zz75Bov3g/3h
 oxQqSKDLqeBxi783sSjIsn53Vh3xfp0Pc0mpiI/hO3QxXeNnqjW7GLRk6N11T8Bw
 ozYLHFGbFzkSlOGaXkNrN2flmJzCaQZc2FN9nu21WJTrrP2Cn7yqRhIHXZg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7acbrn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 15:22:03 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-389f9f0bdaaso5161202eec.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 07:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797607322; x=1798212122; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kXgEaeX4AhT+Qmc81MKlfqoe0jAHPBr+K6NWUdMvzLQ=;
 b=UN37PzmAfQRk0jVh3ziWTS2+Tvvah0dqZtyeIjf02Go9+eUxGFxBTLyQYaGUbapAJT
 nmD4Xs/V163NO67/+L+2ad7ED4q6Z84FfuQ0wWyIhm1OZW4g0z2jHg9ZmDx2uNLREKch
 +PQeaIff4M1RWNfCwrvgO1dgELD1j7q/0WraQzIIsjC24D2XGnd20aeHs53ZcwcQV63U
 pVfQzueMbAKXJTZqaVXkzSuRU6R06YZhKVu9mlt8j6kUJ051W6kGlbF/0y3XQT9tGVf2
 cLL1eGHw6dSXoJuiT9aR59tChFtxZWz3FX2Gg+PjfakYMoBxbqnATktt6ek9hw2FPrn+
 XQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607322; x=1798212122;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kXgEaeX4AhT+Qmc81MKlfqoe0jAHPBr+K6NWUdMvzLQ=;
 b=SGdEh/PcMtgNCQpw410PEUFGjeO3rZi6d+JLCS/K+c0C2bz+72UiTydM3ndmc92eID
 cHdZjuCdCzLewMCTot48LjNxj/lato8eVozPqf/6uVV42kniNkFaYVL1OM7JU3btMDVo
 23noIUK5ziWwEgB/nUOLJf91JPcDuhmMKsyDp7HaDZOYTTadchwp8RtFC+e3JU5n6Lf6
 stqAotiSIZlIT+UD/6yO++la3eS34P2Ql3LUhaFnnFYeWBgfuEehvaLMlNmP7p7OWudg
 ABMt5s9vd+FaeVi6kCpwZZPDl9v7RImosJj+4xsUGDMzPK7t7F8etxLCVrulXUFKzzYV
 AUiw==
X-Gm-Message-State: AB4q+uG29ktnl6gdK0P7KxZTGR/TFTgQW05nNpmqXGsbgw3jHJqQFiau
 85EvX2eII0qUqbfspgNkGpKfrijYOwxPHy5xvSk9d+3hNC+LbGl8uire+HQLgWRj+R9eWpF8n8l
 5/pdT69c8zdKFHSn9DoQ+BXwqYQietqPd9mAA9IsixRmn33e1TfwQIy205sGMlmGuaw==
X-Gm-Gg: AZFdTZfBHcYLpq3BlGemQO5r53aXL2gEj9aXf0D4clFnZF0ZT7NfwplOKX/uQ0N2kQZ
 k+FJR0k+VCzHk+dBqMAmBvK4VeHD44zmi8mfQGcs8vXRnPhcMvJUG5UAt/bHR1RMScOKiMkSrSs
 jPfHN7VIt+2BFbpGQCnXRLWkdiGMZe7kvrpQWVgSdBNqghrZrWZaE/31jsI/3mr7QFymde6eC97
 5QpdDV85b4E7rsItz9fcQJ2AzkOV0eFuI0RYLikTOFStCwJkbkWH2hPY/TK6RY6X8FpPMV022YQ
 0/T63KiPMzP73eRB0s5Jqr+9+H26Z8q1XoaTi7vrvRVZaGpmZ6GrDvBwMls2JC6ylhAPD2g2Q3P
 IhFdpDS+PAAbdXl4uKyLuEcn3AV5Ooqpgbu9H+xJd5RFbNNG3k7l0GCDXIt7MJNAWIW1layP6iX
 Vf8jzNUcb+RXRCP9LFcxcoMKTftsB4Vg7Owp9kMfBSPeviZmkggI5Pbji2CSiJQlLOXlJsNNCN8
 ZFA8K3za0Q=
X-Received: by 2002:a05:7300:7244:b0:389:acac:40f1 with SMTP id
 5a478bee46e88-38a7264cc68mr7663156eec.29.1797607322178; 
 Fri, 18 Dec 2026 07:22:02 -0800 (PST)
X-Received: by 2002:a05:7300:7244:b0:389:acac:40f1 with SMTP id
 5a478bee46e88-38a7264cc68mr7663133eec.29.1797607321658; 
 Fri, 18 Dec 2026 07:22:01 -0800 (PST)
Received: from hu-himchau-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a8e6f0767sm2216300eec.11.2026.12.18.07.21.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:22:01 -0800 (PST)
From: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
To: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
Cc: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH v4 1/2] target/riscv: Keep tdata CSRs available for disabled
 slots
Date: Fri, 18 Dec 2026 20:51:49 +0530
Message-ID: <20261218152150.3912737-2-himanshu.chauhan@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218152150.3912737-1-himanshu.chauhan@oss.qualcomm.com>
References: <20261218152150.3912737-1-himanshu.chauhan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b254f9b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Dl6hwa1UTsAzBJgR6sYA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfXyBTHpy+7KQLk
 BNV2FxCMoVbcWkuxGYjvO54+OUhsTihHl6sEdUz6SuHgx9JDkq0gN8ANcYoeacgY7iVFB0QmpN5
 lgt5FsndlPl5T+NpxASyUFPm2dFesEM=
X-Proofpoint-GUID: Kj0icItMyov-3pl24Z9SsP01PH4uDwsl
X-Proofpoint-ORIG-GUID: Kj0icItMyov-3pl24Z9SsP01PH4uDwsl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfXxTNNYCZj9adH
 eVdnadmKKNQzvp3/YXS5dVZBSy+FlOz5MKqykzLzYd1wbPQlHEKa1ajvKOqBR3zgCkJzUQv7FLn
 DsXVw5JqprL7owDa3fqoiX6g1GSmGgZhnsZ7jr6iAgoeSCutfVs2+ID4Sm4EW/NxAlXcStWgn5C
 Vdk6x7KGwa4U1ybpcnmLWAsA1hXgjRfDcItIbNuK8Z+Be6Yg7QlJltTjiKbLYVxs4Dcop9txBeZ
 zapu6LzF4HP9QKKJDmKr9yr8lsiKfbGaLoK3LzgBIgERDxt/z9V/HGEuGKSgtH0vfW66p2Es/m/
 s+MJLopBVx4b8wG/tkXYRqbx78T3B5CkcgV0Gd7cPjvepAKjibQRbB+omJy/N0V7OnZ/kju6tkL
 ZbKUu6BMzoy+QTlbhC38TYYwVhtVXgdaMkkNYHRzQw2eSxNBSOvnhlbEmYxRkQxosUqX1/YFI9M
 2N4XrVoU5tS/EkaKJmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180061
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=himanshu.chauhan@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The tdata CSRs belong to an implemented trigger slot, not only to the
trigger type currently selected in tdata1. Writing zero to tdata1 disables
the trigger by selecting type zero, but it does not remove the slot.

Keep tdata access tied to the selected slot being present and let type-zero
slots accept those writes while clearing any active breakpoint state.

Fixes: 95799e36c15a ("target/riscv: Add initial support for the Sdtrig extension")
Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
---
 target/riscv/tcg/debug.c | 50 ++++++++++++++++++++++++++--------------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 988bc815d7..07e69bc49b 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -53,20 +53,6 @@
  *     1 |    2 |         tdata1, tdata2 | Address / Data Match
  */
 
-/* tdata availability of a trigger */
-typedef bool tdata_avail[TDATA_NUM];
-
-static tdata_avail tdata_mapping[TRIGGER_TYPE_NUM] = {
-    [TRIGGER_TYPE_NO_EXIST] = { false, false, false },
-    [TRIGGER_TYPE_AD_MATCH] = { true, true, true },
-    [TRIGGER_TYPE_INST_CNT] = { true, false, true },
-    [TRIGGER_TYPE_INT] = { true, true, true },
-    [TRIGGER_TYPE_EXCP] = { true, true, true },
-    [TRIGGER_TYPE_AD_MATCH6] = { true, true, true },
-    [TRIGGER_TYPE_EXT_SRC] = { true, false, false },
-    [TRIGGER_TYPE_UNAVAIL] = { true, true, true }
-};
-
 /* only breakpoint size 1/2/4/8 supported */
 static int access_size[SIZE_NUM] = {
     [SIZE_ANY] = 0,
@@ -165,13 +151,17 @@ static inline target_ulong build_tdata1(CPURISCVState *env,
 
 bool tdata_available(CPURISCVState *env, int tdata_index)
 {
-    int trigger_type = get_trigger_type(env, env->trigger_cur);
-
     if (unlikely(tdata_index >= TDATA_NUM)) {
         return false;
     }
 
-    return tdata_mapping[trigger_type][tdata_index];
+    /*
+     * tdata CSRs belong to the trigger slot, not to the currently selected
+     * trigger type.  A type-zero trigger is disabled, but the slot still
+     * exists, so software must still be able to write tdata2/tdata3 before
+     * selecting a supported trigger type.
+     */
+    return env->trigger_cur < env->num_triggers;
 }
 
 target_ulong tselect_csr_read(CPURISCVState *env)
@@ -729,6 +719,30 @@ static void type6_reg_write(CPURISCVState *env, target_ulong index,
     }
 }
 
+static void no_trigger_reg_write(CPURISCVState *env, target_ulong index,
+                                 int tdata_index, target_ulong val)
+{
+    /*
+     * OpenSBI programs DBTR slots by first writing type zero to tdata1, then
+     * writing tdata2/tdata3, and finally writing the desired trigger type.
+     */
+    switch (tdata_index) {
+    case TDATA1:
+        type2_breakpoint_remove(env, index);
+        env->tdata1[index] = 0;
+        env->itrigger_enabled = riscv_itrigger_enabled(env);
+        break;
+    case TDATA2:
+        env->tdata2[index] = val;
+        break;
+    case TDATA3:
+        env->tdata3[index] = textra_validate(env, val);
+        break;
+    default:
+        g_assert_not_reached();
+    }
+}
+
 /* icount trigger type */
 static inline int
 itrigger_get_count(CPURISCVState *env, int index)
@@ -995,6 +1009,8 @@ void tdata_csr_write(CPURISCVState *env, int tdata_index, target_ulong val)
                       trigger_type);
         break;
     case TRIGGER_TYPE_NO_EXIST:
+        no_trigger_reg_write(env, env->trigger_cur, tdata_index, val);
+        break;
     case TRIGGER_TYPE_UNAVAIL:
         qemu_log_mask(LOG_GUEST_ERROR, "trigger type: %d does not exit\n",
                       trigger_type);
-- 
2.43.0


