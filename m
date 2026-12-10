Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEC8606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Au4Iqmi6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uq0sfKwW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRbX-0007s4-W3; Wed, 09 Dec 2026 19:01:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbM-0007pu-Q6
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbK-0002t3-IR
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:36 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9I8Dk2513181
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=fWN5qhN5GcJ
 m6vElyAY8FOciJSVLjA217ZbWFedrb/Y=; b=Au4Iqmi6Ow0BWIWly8tvZMiXVVs
 LtWYxtTyrwOyUVJH8yML4zb7F3Ui/yirgjddZs1g9Bxyj1HB7P1hkUiNzLiUACsX
 cyWIwtfFFUS6cTMyHj2oEecKjr5agLSYePf/wZR2yzUTu7/UVVCMeSZUoXDpTTIw
 e6D2zruE1kdy5ftDD2CD7pGqROtYTyi7blXaJdx4e7PON8qyhgNxh5ggXczAZFRV
 9y7ZlDRbup07qgO5FI/wdstWMdNO/DkNj8TahkXWpKvwx+Rh/DD6vsMbOxhxfBce
 29FgNfqtbvXiUpwuStUB1mqNIEf0v0nlUcdaZZr1i0kavZ3DEhI3HZapHdQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k15an-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:33 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923d5f78210so631636d6.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860893; x=1797465693; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fWN5qhN5GcJm6vElyAY8FOciJSVLjA217ZbWFedrb/Y=;
 b=Uq0sfKwWu68NyfoJ+MDDGMnNtNw/FLaINBvyX8GnzCKyQi3Q/rGzb65ZQeF1bF93Zs
 Ux/J0niTSARKHJDSOIv8Jwy5i8VJLMgTbtwePVsmDOcugjC1UzH+fXAQGOx2gF2FgTmr
 TTxvkBYfn38S4WbW2bTOFiNJLBw0Ixw7Bt8k8eZBfAPBhsu49Oxhsuhy4rE+h0u1MgsB
 QDK9sj7LayjpDhdxIbtUYpn1zRGBPUuJj9qnwilSnry5f6wdI3H0hxv5jqLdaUxDywuI
 3RZR/lAmweooSuqKRVECTwmHskDhzAjXaKusdKLSFb36FOwnU0ZrU9dAJ7j6Q82FukyN
 vu2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860893; x=1797465693;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fWN5qhN5GcJm6vElyAY8FOciJSVLjA217ZbWFedrb/Y=;
 b=2XB6pzxWMMcxy/n+bCBAJ6hSi3V7K8jwipvTbBWpr0OYzf9zgRcX1954zlJyBwgdKp
 aFXosaHrfLDcV3XcxZTDbzDbxSAkBynW6jDZDXzH3UqEPDm9lfWsZIrT2BSrKfMpvpNR
 n5CXtBBJhywbn1cBP9B/WubgBIaCuXKIfuYFp0xRIaiASFMiPjI8k2355WeUMJjj2k8s
 6H5Ndqi+Ve6oe+2YibWSAw9QJwjGJKPAArx2sKCa2rGfDL6SBcDHwfpLxfO0YnZWnOnl
 4LP7BTLoBjsOcx7PyMBji2ziREjlW6v4GVhL2FGVMLnlMQTXNE/dzb8IN7U7T2T9wZNm
 k4Xg==
X-Gm-Message-State: AB4q+uFiWIN5tzQaAexK7BpLfM7llVFe0oLiBoV8hO7rX4HkKVCE9Hkz
 zkVLAP+Osune9juIrbjkdsWsBF/OFVVrl2mVBM+Ui9LzCUD2vAmx2cHXayVOK1PqHyxwHeO6n9Z
 d6RSnDYmRYqJrz/qqnYXyOySvroy5NPNKnl8DnBwrE/tGPMt3NCd0Fkyn00YmVErgqA==
X-Gm-Gg: AZFdTZe2D1bAI/to/DMB3gXsqfWoMFczfGYYX+duL6DsKF24KD9OKnxttV3gwUxmG9B
 kWX6gK1+HtpdcDILQUgP2YTPbLH8Fxah+KZ5sL+o4ppEbE4xSaNJ1JbsSsSbwA4TNWdICKN34Uw
 RrX9wbOJ/jFmFM0TudAiExQkjag4aM9+v2u9kRYbFs2+/sZP7ynh+fv9alV8GaLU5fji+tU0gUJ
 kAqZcI3QMRq7aw/SF3n5oKT0aCEMUIofv/7gUXm+LuNJKjA0PaJadWkJ//my0aXIyFOX+rR5mV0
 4M1fYCBEEW+YIIxUkMRv7wthWSFAcTpkKpb7Wh5Mq+J5/5XdHuGtEeFsrD1KP5EfWp6rci+b9xZ
 P7wZhUTzBbH0JMPy1SbalgXZsN0sqBsSxJAN4XMGjmrjonfOqq0qdTviRX4XE3OXdUjTJWu9u
X-Received: by 2002:ad4:5dcb:0:b0:921:18e2:4c2 with SMTP id
 6a1803df08f44-923c3707216mr66599116d6.36.1796860892967; 
 Wed, 09 Dec 2026 16:01:32 -0800 (PST)
X-Received: by 2002:ad4:5dcb:0:b0:921:18e2:4c2 with SMTP id
 6a1803df08f44-923c3707216mr66598426d6.36.1796860892321; 
 Wed, 09 Dec 2026 16:01:32 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:31 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 03/12] target/riscv/pmp.c: move pmpaddr read masking to
 pmpaddr_csr_read()
Date: Wed,  9 Dec 2026 21:01:09 -0300
Message-ID: <20261210000118.1212-4-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4Wa3ERvImN9sZa3SLOvQnjaUhVfX3e04
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX83yuGi3jDR1E
 FHtxG/LVnfbYybsYRt2KbaOnFeBw8ncwoNsnXRcvvORG1k5xAX+vZzuKQ2Xb3xbkG0wvIg06QBM
 +EEd/YmWefmQWRRR1cv4tI+Win4rtyc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX3aMaWqfC8RVA
 4PBsjbQdzFr2Kse3/NjLQ5XzXydx4JBnTyinHoqofIpNRkA0LPCz2C4C4el1fYOSnfwN4kfFMzr
 AIQIV7tgblEGkZWyfIxepE383IdDw8YC71vC7lVuVV3QcgXARUxlgl5pRmYnwxHfZz4TcAmkPPh
 Gt76aGKgmKQaDMJQawJYbRzMDGQIgZQsCheTESFCiacwO30LtYcBGOQIkiOoTSklljWcFXRlPZD
 iKsV2hyUvw5wsLQoixK0pSUdK0c4RyTaf6P0Jffwj8RP8fI5b26GHN5PwQZALrbV1IZ7axeHUpe
 VtZt3SqwuWztuPzjyTIIsxQ5RsqN4nIrYSDTcis8CBmcr0atwkxVYWw2N61L6pv7Aio8qgyxSHg
 CF3WKkQBYmCYHmODzbdXrPNxo9NYFJ6dqjL+LYNbCNzBmPhdSujkp6IP+Wqq15iauqcvMEmuk+Y
 tFiCCqhKQqU3F9Ffeqw==
X-Proofpoint-ORIG-GUID: 4Wa3ERvImN9sZa3SLOvQnjaUhVfX3e04
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ebdd cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=rMXdXC52fa4Zn43GwjsA:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090091
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit ..... added the masking of the WARL zero bits 63:54 in
csr.c:read_pmpaddr().

This works, but it works better if we move it to pmpaddr_csr_read().
We'll avoid doing masking for read values that are being ignored and
throwing GUEST_ERROR, something we can't figure out easily in csr.c, and
we'll clean up csr.c a bit by throwing PMP bits in the pmp.c file.

While we're at it, add a macro for the rv64 pmpaddr valid bits.  Next
patch will use it as well.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/cpu_bits.h |  2 ++
 target/riscv/tcg/csr.c  | 17 -----------------
 target/riscv/tcg/pmp.c  | 16 ++++++++++++++++
 3 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index cdb6ebe032..e063eb0ddf 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -449,6 +449,8 @@
 #define CSR_PMPADDR62       0x3ee
 #define CSR_PMPADDR63       0x3ef
 
+#define PMPADDR_RV64_RWMASK    MAKE_64BIT_MASK(0, 54);
+
 /* RNMI */
 #define CSR_MNSCRATCH       0x740
 #define CSR_MNEPC           0x741
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 20eab5dc33..b62f063126 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5826,23 +5826,6 @@ static RISCVException read_pmpaddr(CPURISCVState *env, int csrno,
                                    target_ulong *val)
 {
     *val = pmpaddr_csr_read(env, csrno - CSR_PMPADDR0);
-
-    /*
-     * For RV64, bits 54-63 of the address registers
-     * PMPAADDR(0-63) is a WARL zero field (priv spec,
-     * section "Physical Memory Protection CSRs").
-     *
-     * We'll have to add an annoying TARGET_RISCV64 gate
-     * here to avoid complaints about masking bits 0-53
-     * of a potential 32 bit target_ulong '*var'.
-     */
-#ifdef TARGET_RISCV64
-    if (env->misa_mxl == MXL_RV64
-        && csrno >= CSR_PMPADDR0 && csrno <= CSR_PMPADDR63) {
-        target_ulong read_mask = MAKE_64BIT_MASK(0, 54);
-        *val &= read_mask;
-    }
-#endif
     return RISCV_EXCP_NONE;
 }
 
diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index 5ea52d55a8..cdcdea64d8 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -673,6 +673,22 @@ target_ulong pmpaddr_csr_read(CPURISCVState *env, uint32_t addr_index)
         default:
             break;
         }
+
+        /*
+         * For RV64, bits 54-63 of the address registers
+         * PMPAADDR(0-63) is a WARL zero field (priv spec,
+         * section "Physical Memory Protection CSRs").
+         *
+         * We'll have to add an annoying TARGET_RISCV64 gate
+         * here to avoid complaints about masking bits 0-53
+         * of a potential 32 bit target_ulong '*var'.
+         */
+#ifdef TARGET_RISCV64
+        if (env->misa_mxl == MXL_RV64) {
+            val &= PMPADDR_RV64_RWMASK;
+        }
+#endif
+
         trace_pmpaddr_csr_read(env->mhartid, addr_index, val);
     } else {
         qemu_log_mask(LOG_GUEST_ERROR,
-- 
2.43.0


