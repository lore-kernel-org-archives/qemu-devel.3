Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCE4606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7O6eekF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2tZOWRE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9LN-0000bd-6k; Mon, 30 Nov 2026 16:55:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9Kv-0008Jc-Q5
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:55:05 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9Ku-0000mz-A3
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:55:01 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQ9VJ3326865
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AXm/cPd6fpr4rkLg+9jkv1zf2FU15NO7otTrsjBMLLs=; b=I7O6eekFSxedc1aX
 oebWmb/uS0no1v4raXcrnnyQdrCv5JFnB4VChwPgPsc68ncgvf8d/4jp6ELS44eE
 SmtvZfvcw2RMCbXoSBWkNGomm3zpLoEbEA5JNeDwtf9Vjx4tOwd3QvVt/2vgjL4i
 bqLbldEOOkk3+t0mhzn/7FFBDrhf+reo+6Qexm6iDM13qlt8zDSRqCwoRWlEOHUh
 8G+P6sLsC6PjmIiWwyBfhrQ1x1SFlifNXJHC3+QzP117nt8m29KUg8wRhizCB4aL
 cgVXzFUNsdJyDRyUqcnvubjrJmsxUstW1qOSoi6DMyqPphEaE+EgzwgArABTfmMT
 3xRUVQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793jt52-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94960bd17b5so1678445485a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075698; x=1796680498; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AXm/cPd6fpr4rkLg+9jkv1zf2FU15NO7otTrsjBMLLs=;
 b=M2tZOWREvgnP9Wk4+wsKLbZYTj8dvW0rI/YMRFDvdfnIAYM0QfZuwi8375KGqloIa2
 x6LbGkSawjB273KAsvwaSvqegmTVpkqE3OOFvKkg2fG0RlSeqIu05YEmsAzKmm4tHgbr
 06/uYgdJK0+gnfBBQMuSojGRX8wC/81b7pPwnJ9fpvOcm/6NfOrIfK0RhqSF8IPbHxsr
 JseE5Y/lGTxuc44nidbCcUajc8odVDleRxv4C6t/FwIiCJFFa2xmiGaZFikx3rO/rsNQ
 z/FNmEwcdMixwGvT8vrdXmKr0TIIkrtQl7uYuUommpPibWJpmF/64M7tVGrxBq6YLU44
 of8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075698; x=1796680498;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AXm/cPd6fpr4rkLg+9jkv1zf2FU15NO7otTrsjBMLLs=;
 b=AdxYGEWnV+bQM51j9O4IjaQDD1Y5FSTtz1v3luafIyShL9H0ZIY7FS9pmIHPJ1ZApv
 1ZX7xvQHfcllsB9/7J98YYcK0pQ/ZMcSiE1ufwyShXatP2jnvLiRG4DpVRTZOHgMRO7k
 ny20fLbStqFbvbhxJstCUxPC4/6LSRs+6bU9iqlEw96pqryYy1+D+k/NmRVE56LC0AR8
 h6yTJdUmNrNrVJZiL47XWDUPSnr2Ci70suSXoQeeH2raFfX0P9wHWtC1GO5Lnd7VLT1P
 y36ECl66AbnWhMMpysiE04nGFryyk0ClpzlmUm9sMLbbOxbN1pq5HsUkETmMrBR3x83U
 dX4g==
X-Gm-Message-State: APuU4Z/cEE/ayK4JvwSf5mq6tWqEs8StmMTh0iEbDc2gipSjlQhdqREl
 rFu5dyOFcWmzMQCbT4C1R/EGqgoUS2o68d0vj3D4Iin/tKbfBenBhOVE3VnXir+bSKsK6pB/kZu
 bHXKhmgmxrTzrIc8U+Pnq+BrNlcosWKgSDvpvkDXEsjLHLBCIA11WD8d1eDbgJYAnyw==
X-Gm-Gg: AZFdTZdbcZeI/QOnTvfvVSBX/Uhf1ofuMZBT0BKifRKJlmJbGoUW0O1nIFIoA/4BaN3
 3ocfjjqK6eOz9jwvz2WTpjU60pQdiTCMBEG+WdO+5Dzbys6KwnbWs51pRDQr68YA2cMP+qNglC1
 xo5cWiETqQce/rdhi5ZRVO9JETU+rNoyjIOvqqrZcPj+fuaqLyZq+uyiffEuyabOUzQIHSJZwc0
 T7Es0yvO102cYxFEggXNJKizIgP8s2JEwuiW9MJdXgbjtuCukRHc08EMTAFjf+E6gEZTAJn9GM0
 OCegFElETcFN+pMgQ7D3sikAI49hn5n8Sb+SxXP+4Bw7wY+3KcB/c90Y7DR6iVsUR0wgfEeVl/r
 woBuA1XGnVYCSulVCPQ2vUhFg/1SHJ27de6lz5pAzyGKvVRsxOOXsXSg7cuIifLquy6Uy9AdQYm
 9vrp3H5T/4HoQSqSYq2h8PQsk2vJ/4FI0TPMs9MOQN
X-Received: by 2002:a05:620a:4111:b0:939:5cd5:e243 with SMTP id
 af79cd13be357-949ba80f8acmr6335602785a.6.1796075697621; 
 Mon, 30 Nov 2026 13:54:57 -0800 (PST)
X-Received: by 2002:a05:620a:4111:b0:939:5cd5:e243 with SMTP id
 af79cd13be357-949ba80f8acmr6335596485a.6.1796075696976; 
 Mon, 30 Nov 2026 13:54:56 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm53025217f8f.19.2026.11.30.13.54.55
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:54:56 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 08/11] hw/misc/mac_via: register VM change state handler once
Date: Mon, 30 Nov 2026 22:53:57 +0100
Message-ID: <20261130215401.90201-9-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX7tV+Y+Y6lgpk
 V5hdh98JmGjqlIE+6d0lp0cLfumtffZA/Vmvc9LmM4/76KOLrvZjylqkxxGQfZBJ03va+9h0iFt
 vfHc6Z+TyYYlSwkAm+spHfXB8nvT0qA=
X-Proofpoint-ORIG-GUID: I21CQBhXB8qEQyUhPF8W0lIYmdCR1bfR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfXwHAV0yiwU1ky
 cOy6SrvivDOVsxhIt83Cnq/hcpE53Rhtzqc8+VrKWvMikyBQqVfKQaL0obJ86Bskaslu7qa2CkZ
 0nk365SlzHZxJc16f3SOYbAAJ3hzPg3cmw3THXlLUHlR0sIfO72hPHrciPWNdRLXJPzeZVxolv5
 4NS5bmSZ3fIQ6Yk6jI0fEMARUp3Td0Cgb/NV/lc8ZB3F2DEiotkourgi8YcasDq9BiGF0rsePv9
 K9EDop0zh8vBvCrDz/VfGroRGK0pbmxjC0EiVW/kWElzjkieuo/qiSNiN3eOeTO56MryVd9CDnR
 zmAJZ0YXzQ9CL5OCksnOyIks038OuxW0FIwdLD/WE6jErmhVnYEPDf6v6aXK1P+7Zduryuhb4Cu
 Q6Fk1IMb8UPlNOqP1B/OmKNeauFKxM0djZSium+1Cnma/LVyYlctFuZgc4fWnI1AI7uhRxDQslR
 ZjiH7rAdRulFMnbFfhQ==
X-Proofpoint-GUID: I21CQBhXB8qEQyUhPF8W0lIYmdCR1bfR
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0df0b3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KKAkSRfTAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=D-5DRaJaHTY3LNOEV6UA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=cvBusfyB2V15izCimMoJ:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300088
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

From: Peter Maydell <peter.maydell@linaro.org>

In the mac_via post-load function we register a VM change state
handler callback, which is a one-shot (it deletes itself when run).

However, loading twice before the VM resumes means the post_load hook
adds the handler again, overwriting the old v1s->vmstate.  This can
result in a use-after-free on resume because the first-registered
callback does not delete itself (which is permitted) but the
second-registered callback (which is not).

Follow the pattern used by vapic.c and only register the callback
if it has not already been registered.

Cc: qemu-stable@nongnu.org
Fixes: eb064db94ccd62f054 ("q800: add a block backend to the PRAM")
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261127144439.627586-2-peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/misc/mac_via.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/misc/mac_via.c b/hw/misc/mac_via.c
index 26ee230dcc4a..dfc7d304ffc0 100644
--- a/hw/misc/mac_via.c
+++ b/hw/misc/mac_via.c
@@ -1192,7 +1192,7 @@ static int via1_post_load(void *opaque, int version_id)
 {
     MOS6522Q800VIA1State *v1s = MOS6522_Q800_VIA1(opaque);
 
-    if (v1s->blk) {
+    if (v1s->blk && !v1s->vmstate) {
         v1s->vmstate = qemu_add_vm_change_state_handler(
                            via1_postload_update_cb, v1s);
     }
-- 
2.55.0


