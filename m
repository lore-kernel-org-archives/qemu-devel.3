Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EA0606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WOSacVc3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XjuulyUr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9LO-0000h3-Ex; Mon, 30 Nov 2026 16:55:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9L9-00006y-By
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:55:19 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9L3-0001Xr-NT
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:55:12 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQ9QI3326873
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:55:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TJ3mLgOyRSX3lXxAy7FzBMFjVqA6oVDfxMxM4SPmViM=; b=WOSacVc3YfH0d6E5
 ohFFx5ca1zT04aZN9AwlaUhumO0Qsc3BmiS1aiPi0bweqH6ELX7cIizkZ6JZU07C
 q9DwwbZbtMf4OjwwShe2VX/aSzNp1GaujdZoZjTXN6j8E5GqKkI6NyYkdnQhZY/B
 kRpimlV41Q85z6y12lCQLzZMfNoFtFITpEq7JBRZPKbcyK9u1GgbWcnzZRR0pVME
 thK9MLIuQpPzYY1vKavxSHG8WQmMKvJ1OzOr1ZzFNc+2cYG6I0/R2KF9YOkjv7p8
 sjfUjfWybkeLWIoEtBfwglw4J1H54MRtmhW6skw0Zdnu54RYMyunXJvINTodev0x
 KuSw6Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793jt5c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:55:05 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-946038e22f5so1070337385a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:55:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075705; x=1796680505; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TJ3mLgOyRSX3lXxAy7FzBMFjVqA6oVDfxMxM4SPmViM=;
 b=XjuulyUrQWpoHmUXbaWtMkiSDnJadD8bhU6L5Eh4dgP5FvbV7Px60cc2RssX5sqwda
 Khrz3OctAM7QCi4OauBvF61xEcHdrrJDai78Nrc7zCRc7iTKCsLjCExZTaHt02ofGYqw
 bJ+wpYO3OnomrPeQmucgqMdh0NkUVhQ7DNDvAmySndCphggOhRWQcuALSPVu2ihXfHEd
 CCxDQw1HH1Pp70CLgGuUGz0P1xUoU6XRzShi4yEjuSMc/2Lr32blf44TNJNpUlgJ1a/w
 b/msZYBTcoFBrw/S3Xz0/OJ7N3/1wpE2VRoO9aUDFkCeaqCqAJEuDgiR1a5YY3irW6oh
 5vTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075705; x=1796680505;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TJ3mLgOyRSX3lXxAy7FzBMFjVqA6oVDfxMxM4SPmViM=;
 b=NibwdpySli2N4d/WqnYVnZIE61tfjbiYBq9XInlkeWL4Qi52VV09/jYIbliSKf1ixo
 IdYuLwdD1DHtsunl8pagGUFRyQRp2MZc+/WKqpOBIC6nQa/oWfQYhrL2ZqCmUZ8bvloT
 TpEZ5p3R+aQSdEVzBQQ+SHoTs5oO4hC9hjj4IGgtHzRMEn38WBvBQ0TMIWQjhHhJGZ61
 yKVIJOxAJa+tglA+8VbXb97/Ag6A7m3t8qitBR73I81m82DtnFVvMi+Ln0w2USEOipBh
 6f2ozYn1efCoqDV/eKchC+p2uCcxMFqXRPe0mQTZb3M7e8oFRClAuNRYIDdldfOIOMDz
 d6SQ==
X-Gm-Message-State: APuU4Z9TDrbmPeoUngBao6AcokCvv1cMtNpR0NMNz8DJJgdKcAreRdF+
 z7ABQNX5azpvpUwuerI0FOETT3nquI7L08dP1SFfra2VUqP4Q765jJGnmrjWTTSaNYeQ4A4qutt
 FpvHAydKYCBPF+IX8OCv74vkrzCJcigBWy6x12rHu4aQuh/st7NBrMqqYrxIkqpqvwg==
X-Gm-Gg: AZFdTZfjr+yLI316hqBy1gW/YgKq00Jd0GO32YyWEHXXuoElutoOqPGohDjzV2jQ2/l
 mZ5UKOhOSBQXJHpPIBXfc3zThXrmBW2NsSTOCDrMGo2HUpxnRsrBuHkwjV5pxr64GwcQ8ZY3FXP
 p6GeCxxnK/Yi31Id9+uwv6wS6wMOWcpyjz8HfhGp1tYPkmE9ybVaNpc+43vkDWaEtJpAYbw8srT
 7XYjqB1UTThY4Ivj4bBtZcUGJ/s3l2HE4HoeV4PIMMcg2POM6vt9AqJxh0+vAbrkZyHFqI0oY1V
 C0q3hu2xoztAturXviWu7g7ty86MaCJS2G3Zg8bWJVndU5ijXQ8j3P7ApfLSivK+po+mGGX9m/s
 uNz7v9Eh4LatBIwCH4PxpMrNiR5cQh1SFcYaEWsEO1L1FYM/fRCqsyNLuAdj+Jy80OBhvG1dTX8
 J7Rfx628gn2p5tblqhFT6/ZRQTfLA3Z5EbucrvaKux
X-Received: by 2002:a05:620a:4708:b0:949:686f:6267 with SMTP id
 af79cd13be357-949bac8158emr6799530285a.76.1796075705021; 
 Mon, 30 Nov 2026 13:55:05 -0800 (PST)
X-Received: by 2002:a05:620a:4708:b0:949:686f:6267 with SMTP id
 af79cd13be357-949bac8158emr6799524785a.76.1796075704460; 
 Mon, 30 Nov 2026 13:55:04 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c50sm65931816f8f.37.2026.11.30.13.55.02
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:55:03 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 09/11] hw/nvram/spapr_nvram: register VM change state handler
 once
Date: Mon, 30 Nov 2026 22:53:58 +0100
Message-ID: <20261130215401.90201-10-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfXxMyANyaLAkAJ
 u6EsXX9GHJvY4X3K5SwI/F2ojP0KQqAxM2bCemdsvy/T1eQg7D0T0F4RMHJr7oVgbSEY7gRzCu1
 VY2Yb3PqFCsuPC5WJoajhnLUI7cojEc=
X-Proofpoint-ORIG-GUID: PPpt4qZjw5xvipp0ZJ4551ClcPiQmz6W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfXzvNbfS5PO/tz
 Y+Y/0veB0I5rGm9mKlEUqEKpsfhkFtrEatkiUvckRnGUu/KlYO93aS8kGhk5Hi8kPQffvf1ZuKp
 djHEGv+JjirMfQmWPkphGsLltoyhDkiDxmHyoA6pLhk2P2dP6vXOabunzAvQR4JNEta1nIbystB
 z16q1NAcWU4Bdxkkxfvx+RDKkYiVHbggRnEPJIqChV4QaLfya8aJIafVhEiPxpQXSsCQQFV5hnn
 oyFR0G3tD6MfttGPwDcTyY26w8mddOOsbpRBfQlFFC9aWew5VUPBQG6MhbmhzEl9AejFmPdnfdz
 sx6azIlVNkF+mOCam2pGFf89HlwZ7Q5Z4VzNeoXi8eIFE1ZFG5CH29vy9q1pMmQ5MqbYWd0+rK6
 T5dCWBiURGP5XZkEZLcEFdkJZ0iZX0b47h6VPQDZDjYSLKnHeFQ3xEbocHDmms/O6sGCsXoZTNI
 A8QStsTxMWQnkF2seiQ==
X-Proofpoint-GUID: PPpt4qZjw5xvipp0ZJ4551ClcPiQmz6W
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0df0b9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KKAkSRfTAAAA:8 a=69wJf7TsAAAA:8 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8
 a=D-5DRaJaHTY3LNOEV6UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22 a=Fg1AiH1G6rFz08G2ETeA:22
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

In the spapr_nvram post-load function we register a VM change state
handler callback, which is a one-shot (it deletes itself when run).

However, loading twice before the VM resumes means the post_load hook
adds the handler again, overwriting the old nvram->vmstate.  This can
result in a use-after-free on resume because the first-registered
callback does not delete itself (which is permitted) but the
second-registered callback (which is not).

Follow the pattern used by vapic.c and only register the callback
if it has not already been registered.

Cc: qemu-stable@nongnu.org
Fixes: cf472f48d57a533c ("spapr: fix spapr-nvram migration")
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Message-ID: <20261127144439.627586-3-peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/nvram/spapr_nvram.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/nvram/spapr_nvram.c b/hw/nvram/spapr_nvram.c
index b0f9fe8633f5..0b85412e3e88 100644
--- a/hw/nvram/spapr_nvram.c
+++ b/hw/nvram/spapr_nvram.c
@@ -233,7 +233,7 @@ static int spapr_nvram_post_load(void *opaque, int version_id)
 {
     SpaprNvram *nvram = VIO_SPAPR_NVRAM(opaque);
 
-    if (nvram->blk) {
+    if (nvram->blk && !nvram->vmstate) {
         nvram->vmstate = qemu_add_vm_change_state_handler(postload_update_cb,
                                                           nvram);
     }
-- 
2.55.0


