Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E1F606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcpoVKs7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G+mQmawr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaY1k-0001X2-RF; Mon, 07 Dec 2026 07:41:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1Z-0001UC-06
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:40:58 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1W-0006yU-NM
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:40:56 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQEhS1408912
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 12:40:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 IQSIJl88DuzmdcBZ2qQVe8UDLI1kgBJev0f51+S0AtE=; b=TcpoVKs7LtMdGoHo
 HecLMCQo33nw5FFyFU6csXwkGEXO43ydOmITcir3sNDgjSzjOYqnR6IfwCsS+0/9
 4pz2fkFBeF4fQ0VfjHtwMVQ6wOPoYrz8Ra2EL6IZq+KuCH4F+ToXsgpTUXEfNu5a
 oHAegIC0+jgMd/gy4eGlV4pz4slUOYA7csT3vT6xBhYZiMx2+x5Vrb6I4MbeIyGG
 jl0xRLwT3qWO42Ab2hK8iDG+3oEeQ4W5eGD9Ve5iUu6mHsbMbB8LnkYdl44U1wRz
 pDB9HxVomOv6KSGj3Ix5oiE+G+UEpYmFfzkNDr6SrWemazJV+g2LNePJecL6c73C
 DXy3xw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvyhv5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 12:40:52 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99859876e19so399911241.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647252; x=1797252052; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IQSIJl88DuzmdcBZ2qQVe8UDLI1kgBJev0f51+S0AtE=;
 b=G+mQmawrjLyWH+Oix+89C5YQIVfOX5nK0hHiUUb+tBEGvKBbd84YXp5r2QNndA3ftp
 FpJx4I4CkLHn4e1sQWwI38V8vCWsoqlgaUSzo0yRDxB/tIU/4CpemPDMoH/PsSaT7RvT
 fvJ54sXv1R7773fpnh4TmXxiR5L/I5FXm8QRvR9gd5UnS9Hz5HTStx/nJB2lba0aPx6r
 GUDKVEHkK0bDv5+0AZ/JpepTeZTrDPOYaALRLgsWggyfkbDN6iyF/Yw7RUr51f0OStAS
 PPQFyfAFqufl8xjI4xln5X3dKOuhywKe9zUQmewREztzG8uMBov+iOpzCsqFb+/L2K80
 W8dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647252; x=1797252052;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IQSIJl88DuzmdcBZ2qQVe8UDLI1kgBJev0f51+S0AtE=;
 b=Wnx++PylrxhaqzkmCTEAOwnHyPbb8uV5/0xZPR/VCLVlVgb4PgWCWKX/TIZH2w2RU3
 0kRT4t0LSLUAnDSqiQXqw/vsbbEv348D2Tmc2HjEPyigCwYaBwJ2j9fQ88TIloh84xsH
 FLdxE+8d2QWIAkiiEL5QnTIrMgRnz71I2juSspPzxd8mPV/JksJ2dv0bqCUtC2zWF5l3
 PaEjX7w6yqBfkEWO2jeIM5lP/0BjB938NIQkJWGC4JILJXrFcA7y+/c3/eTS3NUlNZi/
 6nlw9dmMZJ5/ns+bT0EGEpBP/hdPFg3ZjHFRvuH89ezwzRKfV38XHMRe5fLbkslTBRhx
 cPTg==
X-Gm-Message-State: AB4q+uF7E8omiiVs80Neo0laHQsbNksUJSWenuODHJTGjCz9wuTUvjXY
 juMLeZqCtuGe5Q4ShVmT67QRL07D6P3VtZJ+HEcq4nKtbWh15pJI1JTunaQvkQYDgEQ/Z/0+iGE
 hbxF7/Rinhd/5TUxtuVAeu9mBad3QaXdz7XLoYq6od5Wxm6y0qm+/39GvLNJUR+lmLA==
X-Gm-Gg: AZFdTZc0vZeUuswzhFJVcWIjqxTieQ2XwQWCRg0114gjQlaqc4+25upszvJpC+3goQk
 2viGcQd3brVEMoafZoJQdvOEavG5zEMWnMHT/4J9Qf1PXl02HnAcWh5Rez+bhauQyR+eQtj3mJ8
 x6bPF/DZizHCTHPgt60BKEVOZpIvIpTtbbxO5r0e5++mYVsjwEEB1un9EW+uQx7Ui4qwTwPpCaM
 OU+lJ6KkzvLfwU0PFq3he1Wecxu5Dbbz8iuCc1y3mnmL7EFhCGMCVsvH+aYOIEieafxjVAWqQ/+
 GJePCsolm286vCbeLI62ZOzDuA1xx5fAVoTmZWxMycPzuOrovgeUFayFW/LeH46GktBfM1KZ77W
 apA6wdhGtT8+EISKAAax2uDBzbGfTRIs3KFfsy/zPuSer6zYkX8Itk9szOEmPQhYDRZXncUOML6
 Jx4RviL0jak8lhjQ==
X-Received: by 2002:a05:6102:943:b0:7db:24f3:1d11 with SMTP id
 ada2fe7eead31-7db24f32272mr1314213137.16.1796647252023; 
 Mon, 07 Dec 2026 04:40:52 -0800 (PST)
X-Received: by 2002:a05:6102:943:b0:7db:24f3:1d11 with SMTP id
 ada2fe7eead31-7db24f32272mr1314180137.16.1796647251465; 
 Mon, 07 Dec 2026 04:40:51 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm25573243f8f.39.2026.12.07.04.40.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 04:40:50 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 1/7] accel/tcg: Update stale TranslationBlock::jmp_lock comment
Date: Mon,  7 Dec 2026 13:40:35 +0100
Message-ID: <20261207124042.12364-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207124042.12364-1-philmd@oss.qualcomm.com>
References: <20261207124042.12364-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: fcq4NnLa9UCDn6mtiiyRgdemiVIgZsTb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX9QUGF6UOrM7Q
 LyNctGxMAvG2lD6+8JW+WUvMnV4/t8Zmg9cgRJbFpPx9O9uWX9tH2UoDFUQbosaYZx9TroMuFQP
 fAWEzX56b56oXAv3bp4Em3KsfsEmyeqxwLfTWyMtf9i5dtmiXbGa7R/Rlb9ebeJBxjwj1My4MsP
 HBNl9ZCdQ2DlMxb6RyU6nSf3X6D98ShYtKjIMjsQBfl2oy7K/tl4UdsL0C9Rhs77WCz93GovWat
 GKqQBxuVFKIu3rqkJEniuj+tehJRh8F+2VcwG0XP96dw3EXJyZtaR3f7+rcc2wgT4hK6ckr14Q8
 ylbVfOMleIXkH35sF6d/+hhwQpj+shnokND+ErFwhaqyvZoav2rwOmfzbKb23KtBbDwlVOwlIc2
 BzKoX5wIAbPiLUDACe57Oa5WkpsQO2zoBxYpgudfMoMSY2tmyek6Xp4nkNyhOoJVajr7luFzF/A
 X8cTmiGye4M2SW/uRyw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16a954 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=KOFfYGMdUDr6h6J8HrYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: fcq4NnLa9UCDn6mtiiyRgdemiVIgZsTb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX7GbMj+gITpo6
 +rluZFtAe8a1pgi0P8UHynBoQ6NXnI0ITyKaX7haTUpAf55c2/Cd2MCsm9ety06lNUIII3Q1QoR
 CkSErxRvB8/1bXkIkXuaUoqOhMh9JsY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

jmp_lock was placed to fill a 4-byte hole, but commit 9da6079b2695
("tcg: Add TranslationBlock.jmp_insn_offset") added jmp_insn_offset[],
so jmp_lock, jmp_reset_offset[] and jmp_insn_offset[] now take 12
bytes, leaving a 4-byte hole after jmp_insn_offset.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
---
 include/exec/translation-block.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/exec/translation-block.h b/include/exec/translation-block.h
index 5a7a638b087f..f61e8e4ec0b9 100644
--- a/include/exec/translation-block.h
+++ b/include/exec/translation-block.h
@@ -113,7 +113,11 @@ struct TranslationBlock {
     tb_page_addr_t page_addr[2];
 #endif
 
-    /* jmp_lock placed here to fill a 4-byte hole. Its documentation is below */
+    /*
+     * jmp_lock, jmp_reset_offset[] and jmp_insn_offset[] take 12 bytes,
+     * leaving a 4-byte hole before jmp_target_addr[].
+     * jmp_lock documentation is below.
+     */
     QemuSpin jmp_lock;
 
     /* The following data are used to directly call another TB from
-- 
2.55.0


