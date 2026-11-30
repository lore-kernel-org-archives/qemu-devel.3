Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C858606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C8K+VTe7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fVKYNts2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9KJ-00083G-GY; Mon, 30 Nov 2026 16:54:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9KH-000837-AM
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9KF-0000gv-Pe
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:21 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKRB242034868
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /LaF0w77NAS942Kt2DgR/OEBCkTVetOfbUokJcQ85Ug=; b=C8K+VTe7KowaLLLt
 Ifukg4hptCShqBvqrsnkrmqos7scUNpR+X0SMlMyxcfDhDKQx1jXxAuPUsl+Zf3F
 fOTZWsX+kQKN54ChXGwoXhp41wAagESLoephSFonoJaeJTNBtIwebmqkW/j0ewxQ
 iip9RjU9Cm8lQAfmTXZcW08nCVBOYUm0LLcQ6uULC715JH41TOcgTr4G+n/9jdZx
 oP3Sxt1JZu7dO9BTt7gWguWEjeRRb4ggqgTI4xeGtnWQjARkOYKZZgXuxF4YnyWk
 2oiO/J5NrLwVSfvOHDn+fTxDM52ZLgqQP3CYsr1fJJZ4kaV26ANhME1EkGYvGQUF
 CGEbIQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0mst-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9495dd0f07eso1877998085a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075657; x=1796680457; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/LaF0w77NAS942Kt2DgR/OEBCkTVetOfbUokJcQ85Ug=;
 b=fVKYNts2xZJXF0JPCw/THrN+++1yXqTUOA/tj/5iOZmBI+tnAR2RtrICz9tKeRMV33
 CBWEVrZvORp1oiQFgouVdMe+OseLaYwEWaeok/n2iX6CkIy+kcisLGCllXHootRiXqLK
 nvXHSAE4aKzOx7ohgOaeBvzaPYuun74qmrozMQ7a6p1grpptTLmi+DPyh8yB55X0BuU6
 YrECSdJRWfH3jvl3n5Pzr4pBH03kgmRPYNdUJBWkNuFxuaDE6wavW6nKcsZpXYvDg0Yl
 SyEsQJU+t9fW9hH4njdoV2vTe4/WqPUk6tWqeB5/R/V7zl2d3z324eZTYTeTmVE2URV5
 lBKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075657; x=1796680457;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/LaF0w77NAS942Kt2DgR/OEBCkTVetOfbUokJcQ85Ug=;
 b=Gteh8NU0T4LwFStiw6+2Vny6zbdWfQwL0ezGvp6WE7PauF7xdfeeoefq4RxHU/alea
 /6h8lUYKLRx+DjT8HpfeVdkPKIx7ogU9O9xz7m2f629c/9XDqUK09z6eBmGk8oyvHq54
 BV0TlQNJ6IznV4f7R+Wpmo4ixq63oylasoaBubxJEuYednPKzKAgan2ULvbZGa5L6Eh6
 2a6eEHQiczw0hZP+7P4qJA6+82RpDXxHngjAAmqUyUEl/2B5KzqQ7/DHHqFo1JVd8/GA
 pw8eBbCUpTZ/Fs/O9j0QVf2bgsrm8eEu6ggDfqvuQ3mvFqEPSXjyp3K4ZUrXZ3NbXRhW
 BW/Q==
X-Gm-Message-State: APuU4Z9ZBg5OZl4eyMI6udsrCEoBxnkWwus5wWMOC2rSl9IIE/IffbiI
 UKzPdCnsMjdRdJdPQoHqohIBXosCVjhndyM5aws4N+bt8hpKz0BToaqHUPaNw14Xp96TA4l+vMq
 gfEY+ot9txnlXoprflij2IrqTHHib1bWhaTXxNpxBE953I9bQ7Wk0WLohF7gNyv7ATQ==
X-Gm-Gg: AZFdTZeSRCCrKWA91OdDX8Lbx7jsTP9bWmAFPKeA99y2B1aCEg2IWwvFUocKqn4rejv
 nkD25Lp+TfUijKs9LAA0B/b5dUu18huhO4jT8ivYuk/BAUFsQ3K2b/O9lG9SV2Vc5oRBMICr8+7
 KoFqYnUC7XQiwmTLt4KAIUOd83j0dAD16gslJ7xP3LKxruNhS7YmQ3veazRj6m+0K86WRVp3MI4
 PMCuLhv4Lv/SEOOk5+ljQ9XSfvd6CEu+6KE5MFeAU6xuPmZbN0ANbGurAGEc+X914lAE2aZ0tLH
 EkyGfZKevzTAnza67Yj6NZxWDFOK0z4tXYc8f8i5xTCCJ1vaqwCpr+4hcC0rfYnmHfabkDnc69I
 GnBjcUFBw8zJ2YlLL7mnON+cYslBUHa14RDruA0TmiqoWNSVEOSEhNPCDbIhiiefHsqS8PuWZla
 79Amsn6CURlcDw3biQvy7oou9AiTD58zXAn/XQrfIz
X-Received: by 2002:a05:620a:448e:b0:949:7774:9824 with SMTP id
 af79cd13be357-949ba8481dbmr6073166485a.9.1796075656700; 
 Mon, 30 Nov 2026 13:54:16 -0800 (PST)
X-Received: by 2002:a05:620a:448e:b0:949:7774:9824 with SMTP id
 af79cd13be357-949ba8481dbmr6073161985a.9.1796075656027; 
 Mon, 30 Nov 2026 13:54:16 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b3a7sm1070798375e9.3.2026.11.30.13.54.15
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:54:15 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 02/11] hw/sd/sdhci: Cancel queued DMA progression on DAT reset
Date: Mon, 30 Nov 2026 22:53:51 +0100
Message-ID: <20261130215401.90201-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0df089 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=Oz4jNdGFPLS9ddvAwioA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: ulRKglSeJMI0HgFd_90KYLyOuE8bdmu7
X-Proofpoint-GUID: ulRKglSeJMI0HgFd_90KYLyOuE8bdmu7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfXzsddXOTRxldU
 SGdsP7CI2IEB/LT3rWd/0kFHkrvHKeoeB77JkhvH8R0NmoyOvWceb9ybADDjPNghNjBtevykXZP
 uifO91PItsMqEMBe6UJ00+BkkbTrvIg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX5qy3R84EUk5q
 U2n0zg+O3kcwENVxzJPV4gU5sP4bqmAP01qYEHMGlsITzAn6ZY+KqlpwimjJq5Vka2UbFed9OZz
 +bq+NJxUTpyCMDuDG86d2Ptez7NcSZOi04LPrYB4ajOX8RabkXxdGj1sQmGulIKQOikSDFe7KsI
 t9PyftFzUUDwnJF/EsnxiX8TDkH4Sn9DZ+XhHvhHiSZz1HvQ/zp4rhIw06z7XBy1T9uwWQDXWe5
 WSvxZcHSMKksT2umhV8c5Yk0X3XgNvZpjH2Y4yK5URW0nwyBgeNH4kz+0otikXAhW/eFQjMV2qu
 SYXJIaEi5k8FB16SNxsi4H+i5ZxoYm8/ImRgmB/IVVzHjRZ9ZU3Q6IMcdYFauCyQVzhEmsAebqL
 pbC1DHUPQj/650I0ncfEBmKL5viwUgHcJK8W7wN0PvpJDnvsFGIwZ96vTheW5aBmeMBsiu13O0w
 H096l2a85mn9KgrdDUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300088
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

A DAT reset left the transfer timer armed, so the queued DMA
continuation restored DAT Line Active after the reset.

Cancel the timer on DAT reset. Software Reset For DAT Line aborts
DMA transfers (SD Host Controller v1.00, sections 1.5, 2.2.16).

Fixes: d7dfca0807a0 ("hw/sdhci: introduce standard SD host controller")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261124073406.87537-3-philmd@oss.qualcomm.com>
---
 hw/sd/sdhci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index 1e70e1e7dd52..695de6448f89 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -1246,6 +1246,7 @@ static inline void sdhci_reset_write(SDHCIState *s, uint8_t value)
         s->norintsts &= ~SDHC_NIS_CMDCMP;
         break;
     case SDHC_RESET_DATA:
+        timer_del(s->transfer_timer);
         s->data_count = 0;
         s->prnsts &= ~(SDHC_SPACE_AVAILABLE | SDHC_DATA_AVAILABLE |
                 SDHC_DOING_READ | SDHC_DOING_WRITE |
-- 
2.55.0


