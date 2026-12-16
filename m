Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9C9606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgcEqfi8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VnIek/o7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd3u-0004Gm-AR; Tue, 15 Dec 2026 19:40:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3k-000492-20
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:39:57 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3f-0003be-P4
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:39:54 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGOsU1178496
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Mf7KEHut2CA
 2QyFsxKpDjezH0jucSE+MjLagLMBtBGc=; b=dgcEqfi8MjB96b5TtsT9Gl7y7xX
 5rUdj5pFPiy/VZzNnx9eUdD7Xl1Ld0STAsC5RygG85Evd6eYVrY8kzHkKpKtMYfB
 e9kUEDviOLWcrfQfuVj8w8bu4JfHJK/9mARvZbmaBFM9jnjiBKHJM48ROfYDOkTt
 L+6cpicchPTuswhzIig2UFLGd71Pr4VcRskHGge++sXFo9cc2xU3ZuZzxskHCG1R
 UaZe65I+/EDvpL9kqQmTC1JlmqtlWqiBrPn5DbA4BoXcTGXaO453+jouhHODCg97
 E+1O5xjnrJl3FZkCKupe3XLTYsvAL8jMeKdwkejse8CPKlfo9PqZ7N1XxSQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcfs1nv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:50 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921dafa1ce6so26741706d6.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381590; x=1797986390; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mf7KEHut2CA2QyFsxKpDjezH0jucSE+MjLagLMBtBGc=;
 b=VnIek/o7Y1njvjII8rhFW7TwdZK+CmkBfgrkKkV0SqW8JXmquOj0HJinbJ0YdOUH7g
 4k02Gxxl9POtz+odLN/yOcIytUnKz4cW5iaVqggyJXC+NPltqy7OeFnJkwiPiAqbTwJ3
 ukZztvcjYlUdllkKQbldPSDekvKMyxP8Gzq/Ncckh/wPJhTyn+rB0eeOqoq88bwB4L6q
 pnUw3HigbL4dBYPn2EmuWDUgHFyZE2jh9i6Zip3SVpXXoAz53NJydibuJGkbvbDCWOU8
 hyAAbeQnePW3ZOAZkVk1d/u2bDK74O06wlqA1nTEXBM43evUKyOsqUTfHu5t0ttNeOJK
 npAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381590; x=1797986390;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mf7KEHut2CA2QyFsxKpDjezH0jucSE+MjLagLMBtBGc=;
 b=x5KdTPqk2Y1lf5i+8Qa6cXjmjVtLJv4su5XY57P/BvboTxZuKI+lPt4mrtzI3m5jlK
 DqOgooIgyyQemusl9iBfo2nMzTDxQmUFaGeIKN+EapY7wJwI5xQQcomnxPLakR49Tc4b
 F2BbazjYZR+4MFYm4t/Yn56/gr5bb3JKXIWqAaYdnHGVuWKuNjOofoCT1u8IolF9ATzB
 6vxGLTLe4WpLaoo+38b1pNr9TTQxff5amjgHEURlUTupPvj3+blm3tHocx8cz5Ocv7kZ
 dXhFZ7rCR9pa+rilGe2H0xCQx7WRtUeUJhS3OtDbNI9SGhXuMSCZIr+oG9UMUCPgSauO
 Toyg==
X-Gm-Message-State: AB4q+uGltht5wXg+cZfu3mP+3CZ4MAzQL6x2IvhBMxvM/D42rrgPtgji
 oNoEGmv7SZZ//HMz1/WF0CcS8iU+wRDQlZ7lfhYcKg1BrdVSa132dMt73F/dGscM7fsPthWQrGJ
 SHbMxN9wcqquamrtGRbyNejh+jjjBeFjTSPDP4QQRfQFR+ZVftImpYATdc13ND47wuQ==
X-Gm-Gg: AZFdTZf9Tq5BN5W3JJ8fBfn5VP3rqSxh3rW1Ywn/pNKndkHI1r8P9e3RvztfsP+Wa/V
 mkwmtqTI2v41F5TroOw6sLqMOpinxM/EUBMptxIy340wCtKBHE5i1EjdEeJ/kgaKutwETmM1Nc9
 l9/guCO2Pj7o1kCaQxUVNz8KsvFstSx8RoeosxwhNGH19U/QNXJmR+riIeJaxzSZ1+5kdNwdC5E
 lJDs9DJXbN/D+tKjZl16BGQ5JLrl+PtPuDozlewR6HDdzcZyqpr93mQJFG1GfCUlmgFAbNUSe43
 SQP3P289nRcNroy7in8ORicJaNqnA/7mimrym6drI1uVSkNFV4SPjVCPvEl8PscHK+miSAfTPLV
 K02j35QvbxAdE70Q6+3q2go0W9IyYEj156ilsiaNpZuGKXqVT1CCT11rpGXM0BOIt6dBKSs/C94
 yUE7B4dXJjqgLbeYWDesTKtbTTP7pWEyJGIWH9oPlCIw==
X-Received: by 2002:a05:622a:8595:b0:560:2109:8a70 with SMTP id
 d75a77b69052e-5603dc7a1ddmr18925971cf.24.1797381589856; 
 Tue, 15 Dec 2026 16:39:49 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:560:2109:8a70 with SMTP id
 d75a77b69052e-5603dc7a1ddmr18925701cf.24.1797381589354; 
 Tue, 15 Dec 2026 16:39:49 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:39:48 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 03/11] target/riscv/pmp.c: move pmpaddr read masking to
 pmpaddr_csr_read()
Date: Tue, 15 Dec 2026 21:39:26 -0300
Message-ID: <20261216003935.8783-4-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b21ddd6 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=JF9118EUAAAA:8 a=rMXdXC52fa4Zn43GwjsA:9 a=OIgjcC2v60KrkQgK7BGD:22
 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-GUID: ReJdtXjHoNs8MVZbauJCSNUJzJSODxnR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1Re7XcRLHCBE
 9EzsYzhNtTuzKFrDvETigdkZjmSWWyO/XiHvsesEflXo3mBTkDniJEDTWW0qYyk7kISmHryvODF
 tMMXCQZYDO+CskeNor4RPd9+5e3DQpN+1ERGxyQdTvDwY+M4VfmbB5f4TXJKFqKE36BBJIYogd7
 djeeoc51K8IhSq8loUC8jBpK081QLp2hxK4BkPi7ZrmXXWwRrFKyWycvHOTMIq6dficeqpmsvDJ
 X2wuBdyAsZkXN2cUjG6vlrtoZb3Lxr7vCUDOPb8QGOkaKsV+WVS/+WRce5+ePrVaN47E3/pK0qR
 zvQQlOJ9fFHG+FAS06Dgl1bahsGW54HlwzxTsF5C63DF+kCVY6kVVa3uaRKtV611lZ7wi9rkqQH
 gRys1es13uo/A2iA9U+vP6TG9nywiQ+X8oNO8fxyu3H2yaEThTDrusuccSLMtey03Of7TCZmVRF
 NVyaQVdvltxXXeNJvLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX773MZaFYv8sh
 BsJfslg4C0JArjM6dflGKqTg8D7Li7lT2+oDSejhJG9HuDgex7Fo9LFMwaaynJN1q+Z9pqPfaaO
 v/K5+kJOG5xO+r8WZ9i8dSyMhRchmk0=
X-Proofpoint-ORIG-GUID: ReJdtXjHoNs8MVZbauJCSNUJzJSODxnR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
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

Commit 53cc9747ed7c added the masking of the WARL zero bits 63:54 in
csr.c:read_pmpaddr().

This works, but it works better if we move it to pmpaddr_csr_read().
We'll avoid doing masking for read values that are being ignored and
throwing GUEST_ERROR, something we can't figure out easily in csr.c, and
we'll clean up csr.c a bit by throwing PMP bits in the pmp.c file.

While we're at it, add a macro for the rv64 pmpaddr valid bits.  Next
patch will use it as well.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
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
index 59abd43027..2de091d820 100644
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


