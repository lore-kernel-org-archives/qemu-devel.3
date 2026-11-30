Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DAA606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=guIkHWTm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d5+z3O47
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9KX-00084B-6A; Mon, 30 Nov 2026 16:54:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9KT-00083q-L3
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:34 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9KS-0000hj-0K
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:33 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQ96H3467225
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 c1nAAt72QQlsLXyXXUT1KGIOleVH8AMYHVK+DsKkkiw=; b=guIkHWTmVVwBN9df
 3oWdn9eHnQ32xmJM6aYIsqPGF9t4d7XvQ4fxxwb9Wbiwq0LqF0OW6c1iUORmlNjw
 Def05y9rZl0aMhlcZD7pWRWPeAuVDq5lNvqLlWxU9yUDqr18PSOTHPulXq9obhWz
 i+71BxjFmiHmPv/ToVRlWpFeedLK2zoPMTpUSZ2uUpuFjOYeGcuw2aGEoQx+oRbt
 4WSrOBn83fpiZVqcZGmOHnQFs4Jg/2DGWY0nGp39yFkCL5EDV5GVQZ7VldsqrhLe
 7ryZfL3BTdWc2/0fYlKuo8MXoSYTXMCQYRupNMokirnIUvxt5DR4OjVyZzNjHnmA
 kgf89w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgremg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9308eafb465so2097417485a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075670; x=1796680470; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c1nAAt72QQlsLXyXXUT1KGIOleVH8AMYHVK+DsKkkiw=;
 b=d5+z3O47RXSMhSA/xbKtzb16KnfVGpQkECdjOSF+Jkzxtm9XAX1uc7Rk2UXW07VN45
 i4fCug6rMLAecH6m/g9+3iEysWpwzPRumUPgc5kggEkDlaVi+aX1tt0/kN1PhHkogqlq
 L1bLj2WmVdGqB77dgOEXLtvkSM9LvcqZLRxW5Z+jlMuo+swDhXjfBjImIZKBn0rtSvBy
 wO0MGhypIqIzQNDoDOOxkxQ9sanTJnTuilgBeKr0LSQRY7ALJjLXhbgzgvj09aidlAin
 UIDXj8SMPEQZ2ByrPd3GTmv4Me53Yl6fp0xd4gWs9JWo/YRdTMW+W9jSheniNwUOiYyk
 W/Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075670; x=1796680470;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=c1nAAt72QQlsLXyXXUT1KGIOleVH8AMYHVK+DsKkkiw=;
 b=knA+BncImxDzlFLwk7zhrhlbXXR4Kz7qvT1fTW4xkIOZ9UGEiwg1onIUsliKKlXgII
 lFe5qLs1AwFZjkEFJKn62QMhcDRUvtH2GielcM1dTp2ReSrSeF6bX029fuUJFHXGirHp
 ns6rb1nqTADydCQ65tiCG+WjIUIiUf0N1796n0IPJ7bePDezhr7+6GOEszOxwlc8VTNE
 rmx/jfwQ1QOwIWukAw2EjR+JZbGQGBcZnub6EYOPX5N9gO8v/00DNWyEMPINozEdlISH
 FiXdeH268JXhmHFHuNLrZJXCElOyN9lC+7utIHuZU3gHIpsQ8UQoiBFXVXVgxG2+Qy/8
 Clcw==
X-Gm-Message-State: APuU4Z/JUZDTE1JUZpQJuf9i77zLp0R6Uv6M4e0Cet1IRGX3yTLl4Mfu
 QkEiE+vKfg54ZfXZkfIwVXf1722UuOFgqjRQWizETi4d+eI4+5BT/DT60u/q1gaBb1QxUYxoy3+
 xFtxZkZcacYATnCLxD2VecAaMYKWVQfZyPGBSG8usFfvPw/kB2awWYu8wBjf225ppJg==
X-Gm-Gg: AZFdTZeZiZX4OvdWtWU2w1kunpraKdd1Mz9tbq/sQUU+hnSGNndnJACi287wW7WQVhM
 2iy1LREH+ppiI2QrpY6rO504+IAxlmicmeO2AzBXOqZWmMb6pF+CzHdKStSxaf+AFdNp0vAXPPA
 Q2Bwh4OjvnFlIjGQfAXH34sbMz7ANYnehFjsAzm0AKzTqVDn5zcXHEH0+u9AnmbGRw2x/IpC4Lq
 6WNuNBhaGpKIKS9MMc6pFdGjjNowXArmQEvEK59DX2NOZY9P5zB9qhSrVMeomdF6xQ9QnWLnUIP
 unfAg7tUsnjwrQTVYB26vTqsagK4kbOSZM8hNCLwm7dWh8Ji9U0WafSXKb1hkumlmWFe6d2ggt7
 Rnz6AIYG8DWg3yeiA8oGjT0mVQRRqKtztfry7Q8trmpy08UZFvRKA9yr6enVjBa/IJeHxMFhRQr
 Y8gB+1SiHyd/RSBV6sTPM6xBDbHbeWGUxKsZxXB2pw
X-Received: by 2002:a05:620a:8388:b0:949:5fa1:4e5d with SMTP id
 af79cd13be357-949bab23228mr6400484185a.64.1796075670022; 
 Mon, 30 Nov 2026 13:54:30 -0800 (PST)
X-Received: by 2002:a05:620a:8388:b0:949:5fa1:4e5d with SMTP id
 af79cd13be357-949bab23228mr6400480185a.64.1796075669486; 
 Mon, 30 Nov 2026 13:54:29 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b39b6sm893778855e9.12.2026.11.30.13.54.28
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:54:28 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 04/11] hw/sd/sdhci: Gate Auto CMD12 error status on its enable
Date: Mon, 30 Nov 2026 22:53:53 +0100
Message-ID: <20261130215401.90201-5-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfXzgZLnaaTexOd
 SxA1mKjYr5zQLxVErzl4PR2e34h2I97dwp9o07ISoxepy20dOSJAQ2m2BlcQcOBpBTTyX7zJXvZ
 NxCxrZZbgXMVo/WPUlr6yAVgX1B2JxwdFM7lZJUPlM5WlbK+ZcgvZ5l/T1ufG76+frWacgIHflU
 XUOhCHD19w6WMBdWetkigBRy/576SY+bPIFUqg8M5DfkQOIC8sK++B1ENaOSTlNNkdtDdd4i6ZJ
 0Sd5wRav/Lmb7x44mF3kp3R8yhEcLVgRIBynhCEdC8TK0C2fp3nByASdOiibxAB5gMMhRXpHd3l
 X+WZQYF7DI01bCZfQ8qLSinduD2JCgXnVnWe2/88MVJdy2VVrjTxKRmpQKfZDpwGA02mgI4q7ZI
 fMR+aPCQ9cEZ1/TajjQp0L3UWuLduH/gsNa8HBxJRfOlzGOMmWtg2neSg5ygliNWM+n9HMSk/Zd
 FCeZ9iUQILFCmjIbpbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX6NXLL9EsR/Vv
 7Nab010SIyGHhqwvo7qluWVrSgpiXp91OmcKfInf5LlMAQfYPBVbST/tRSS4FiOzFHf0y/WGpdr
 mDAkHL6SenRRlnQ4Y2zXX8hozAOgErE=
X-Proofpoint-GUID: BjW2rnP_kFCoEXWDXiBzX-0ywJfFlvRr
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0df096 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=Oz4jNdGFPLS9ddvAwioA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: BjW2rnP_kFCoEXWDXiBzX-0ywJfFlvRr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300088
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Force Event write for Auto CMD12 Error Status (also reached from
the Error Interrupt Force Event register) set the Error Interrupt
Auto CMD12 bit regardless of the Auto CMD12 Error Status Enable.

Gate it on the enable, as the command-timeout path does.

Fixes: d7dfca0807a0 ("hw/sdhci: introduce standard SD host controller")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261124073406.87537-5-philmd@oss.qualcomm.com>
---
 hw/sd/sdhci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index 9bdc898e7f54..f33e2cec9b3e 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -1442,7 +1442,7 @@ sdhci_write(void *opaque, hwaddr offset, uint64_t val, unsigned size)
     case SDHC_FEAER:
         s->acmd12errsts |= value;
         s->errintsts |= (value >> 16) & s->errintstsen;
-        if (s->acmd12errsts) {
+        if (s->acmd12errsts && (s->errintstsen & SDHC_EISEN_CMD12ERR)) {
             s->errintsts |= SDHC_EIS_CMD12ERR;
         }
         if (s->errintsts) {
-- 
2.55.0


