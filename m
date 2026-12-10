Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E69606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oWcVflBB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZuS/JYqQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRc3-00086o-Eb; Wed, 09 Dec 2026 19:02:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbq-0007zR-Oj
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbm-000574-8F
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:05 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9Np6rH3135625
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=ruQu1hcrqpD
 MYMqVYtVe+KPlcNyQC8XTlIfGjNiGlBI=; b=oWcVflBBP8YfsEd4ZfQcxRavWc4
 q7xYSlw5HTs0ohWl4hlvBSkSEfa84oXSZMsw5zOoCDi6kyZ6bRJwaUUaCAaLeb6r
 xX6RLst1mV93qLbLQSeHipyLj435q6yxjpZ9sJmsdnY9N4ZR3qiaCEDqFBHKYSVf
 mgf23xn36mGDEcWXDDFaHd/BXij32pBsIw1BqJ+8q5ktb7g6fSGU5LUql6ZJDW19
 UGaLqhf0NhoM+AFKnWmaLmsH4ZgnArYvpk3nXCIYqGXjL9abh6f0n1GCcDMqw8ez
 pseArnuWggZA8Z0EtQfMKkChC4QWLzWsA1Jz61Rxp5PPZw+JSZHsnbw3LTw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb521hnb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f3969a2a7so243846085a.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860911; x=1797465711; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ruQu1hcrqpDMYMqVYtVe+KPlcNyQC8XTlIfGjNiGlBI=;
 b=ZuS/JYqQt/B3+e5szreZv7UkQ/AkGmaunKZjbhx24aUeOJUbkhV5JJ6CjakwQb+t//
 LzrxjfkQfLaY769Ol3kHxRLfVDufiQIEw339qq0dvqL7IB87HgrFXV+TcDs96wQI6jW4
 Aa9wwJcU74lcuRLl8TMhjNo3coU8dF5sqLYNnljgltIaqWASKnPv3t42oYApp+6N0omF
 2IdZj0CQiWmZicSZMGJseQSnTAdBHH4xuEH1wz9WD7e3mjOE5yhByArdcYjW6QsHUapC
 M5Eo8bC5M1sgJuXKE7c3pW+KPs3lRT9vKGZTGaSlnNJmI3J9NDCFujiEEQ1UU1HBM7bd
 9SfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860911; x=1797465711;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ruQu1hcrqpDMYMqVYtVe+KPlcNyQC8XTlIfGjNiGlBI=;
 b=VzErG+1Qp8GYX+GOxtppLTye/OMvdwvajOMN4rJLjA1qIXltvGHIzacKCAsyXqdm2w
 RnU6YD1P9uxHf8gSgB4GrPsY8EZPx4nBmJN5Al2EoOMLaSxqAW9cdYAucojK5FQWxOLV
 YaRdk58rbYkHPWz+l5qqpuwtqs7fDMOCULZHrvgoiWgY/jX5AvVTfAiuztHK6LUr6R9/
 bv4IVKpBnxZWEAzVAm2Caqz4vM6SMpGbkMj7UiWIgBDLg4InKhtKbt/UhBi/3EDuldKV
 N++sy6uVVvbrIF8q9JowzkkQCnJshMagvbnYFd1vG6HXQWUmTJRW/B10LTn10pprMI4X
 sgJQ==
X-Gm-Message-State: APuU4Z/50gHyVRZ2m0a1pC+H5ihZY8g0GzoKhg25S7UCvq6wLLjzLFTx
 QquwL42oJq1Ws4cA+J44AWm/hCY45Uqj/Oslj1b3fq1pQkMavma6m9RMbKoD8pViH2F1RfhKMRA
 d2It60u6gfpFMRSaReys8d79cufbZLzvMLWrxrEr8MVgPaF+W6QRINhDvxtik6nd3+g==
X-Gm-Gg: AZFdTZeesmsZ1nRsVdV3FhKtt6ADNP3LyYA77mRQqkoC0R5WsiBUasf7Bo6/svoO9Pf
 g4ycVtQggS+thaEFLFHJ34HvcN9V2YuC3ibiG63iXm2WhjoZiIa2aSy9kmmFVayEShJtjXIAPRf
 pZ1zsLJw/4hayyEXcvzYmJBopY+AADyM1UTV9ZEFuI/kw5gybLUNMGGA03YPeNdcSamJQtnGDMi
 gIMdF41k7e2xcewQ7m2QUmXeGmNb/s06YZwxx7kjdQTQerP4jGqvB5cSdAIRxMso337BAN1pu5B
 il5xgxw/dqVI3n+clmNKtTJlLjX6qWNDhYeM40MNkwN6+ODuGZLsDx+rr54+1rYXJdhY3uU9cKY
 XT7p70lXMUMAobctVyxNA2cWXFDL848ViteaMH+1FhoMZumCAEFQ2u02GY86CLT/JCdGjkvxB89
 MA/NkSh85d48c=
X-Received: by 2002:a05:620a:a98f:20b0:94a:ce9d:c050 with SMTP id
 af79cd13be357-94ace9dc4a8mr310217985a.36.1796860910515; 
 Wed, 09 Dec 2026 16:01:50 -0800 (PST)
X-Received: by 2002:a05:620a:a98f:20b0:94a:ce9d:c050 with SMTP id
 af79cd13be357-94ace9dc4a8mr310213985a.36.1796860909910; 
 Wed, 09 Dec 2026 16:01:49 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:49 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 07/12] target/riscv: clear first_stage_error flag in second
 stage start
Date: Wed,  9 Dec 2026 21:01:13 -0300
Message-ID: <20261210000118.1212-8-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: mtrjTMq6peLUMUjcPPs8CEa4HghGz93G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXyR+AHU1/Cxdg
 H7aJn4Mp2DGu96fgo15AJ64cwLbA6XXueEWy6HeSQfMijRRwJpp+jyqhca5WKu/O5/jzJ8uDDo4
 aQBx9sZ2BO/l1w65VKgu17BRzplcNV8O9odmHCIpULkrD5ZUg45slGrlXvKTEDOZ9A6yQ/lGVSU
 DJ+ZLOFqv01JsrMehbXXs9JEMDHh2vBXMYqA6lUU9L4uqzFfamCrWHehi0ow79oSR6v44wItDnn
 /ErWxvjSKVUrKumNLJsVuvyTzy78wXl8o/44G3VI31+vnB8BOJDCQNbZNf1oI208W7CYUUNKnqN
 3gw3AmupOnKlgVN98+GrKnP/z8kN/AlGO4cRdKez/gAmN3xMPECYLLZ68XYo32W/xHQEt+26yqh
 mbnwhXgqgJ80IsCJ06pMvEk3Pdbg04jVSLuoOmJxdqq6klqSY2RdczIbRF8GFc+dBJFuE7JWpp7
 xl1gXsSQ5z+sCJb9+iQ==
X-Proofpoint-ORIG-GUID: mtrjTMq6peLUMUjcPPs8CEa4HghGz93G
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19ebef cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=BBMmvZHO-MrYnzq4vTAA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX4uKd0M6TQbqD
 ga1fgH9PgM95gwQmy5lqmqzi0znErmwLhcsTyFjGApNXFEdNA6HSnUXyGdAsOA3N010pKE6pH6+
 orwe2zdjwnqVJE1g0Vk4UYREuf0XgFA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090091
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

We can set first_stage_error to 'false' as soon as we reach second stage
translation.  Any fault that happens after this point is no longer a
first stage error.

This removes the 'else' clause for TRANSLATE_SUCCESS making the code a
little cleaner.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 7676132ddc..1d03e105bc 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1804,6 +1804,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
         if (ret == TRANSLATE_SUCCESS) {
             /* Second stage lookup */
+            first_stage_error = false;
             im_address = pa;
 
             ret = get_physical_address(env, &pa, &prot2, im_address,
@@ -1829,12 +1830,6 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                               __func__, pa, ret, prot_pmp, tlb_size);
 
                 prot &= prot_pmp;
-            } else {
-                /*
-                 * Guest physical address translation failed, this is a HS
-                 * level exception
-                 */
-                first_stage_error = false;
             }
         }
     } else {
-- 
2.43.0


