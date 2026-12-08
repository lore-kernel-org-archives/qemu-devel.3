Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01242606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FCMcGXpI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xasNC-0008S0-Tk; Tue, 08 Dec 2026 05:24:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xasNB-0008Rl-E3
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:24:37 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xasN8-0002De-Mp
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:24:36 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7JUstI3040123
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 10:24:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=pp1; bh=OSUcQ++mGRPX6xzX9QtN+fiDyRjq
 XwttDckOv14LyYQ=; b=FCMcGXpIxE6JS1Cct1MSdtIvZaOlQOYnJY0G/s+9tluP
 C4QulHDqVe0hvRJIjBgdjfOav3uR3YDrm+0ARsYdT5xhmexPcUNn1l2hnlCtzYYW
 zOJXZTw5Dd7HnbEvAe/EZXNELnOtVdIC4UkEpqVdN3P7gZGeWiB4l4qMIotjQVaI
 iIxPIDq42BbS2PlEME37CEJX7B1+G1SX8VzGx/8aTbAyK/W4GElpAop2EsU/qL+r
 AZ4H8lMErhCrA5uasNs8746bQ4lh59Y9yvltEhi1B0yt3Vkc67SUnVBAIVZY97U+
 VNM+w/MUWkSLaq5LPMLvHzwH69ij8Nxo7WpvwHOokg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3wm21-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:24:30 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8A3xAY3869863
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 10:24:30 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjg1gb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:24:30 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B8AOTde32178708
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 10:24:29 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7538B58066
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 10:24:29 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7E0CA58055
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 10:24:28 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.36.14.223])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 10:24:28 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 0/1] ppc-for-11.2-rc4 queue
Date: Tue,  8 Dec 2026 15:54:24 +0530
Message-ID: <20261208102423.35153-3-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXxqSaUnM3l8jH
 P+jaszP2o6uI7q1dBEvfAibtyKqDcHGztXgph3v28IfmqDAr3UGGQ4794KO/FQEZQ4pM7YUl3lL
 qwWBkywUQg1QCN5+iAkEY+dgKHYs0bNjExCkFQB9KBiWm6nWv85w0G/2mW9F3Y3xibq/3G2Rw8r
 w3J8Xxy//rqkwKMNUO2HtNXuvVDD9yqKIzN//1ESwL8935qmRvm2jWPwWdGoS4alVjZovFFsAlW
 8J1s+4VENmL47ula7pOHjwvPMj1YlGi+kWnFbe28rwl1ZjkPL7fj2LI4e7wzGIQ2pwvYgOgRPgM
 rjHsSyCpvyeev8hKRlMoj3Lv0iEnUDKlxrPoH+zCgAr/oksHjgzt4x6Yuipl15+9NnKdahZESV9
 YPOI+i51Y06fuTXQNa7T0teLtZPCNjaG/sUK0W+yS52O2M3wDs6yh6cajIu6QvvRhzsVlywxYj3
 Jo6oKuZWvAyC0Oe1O1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX7dXHx25SJm2L
 ZhEO9Z/ey/jDrGjuGOkUfNgadqKSO4b/rZ3OPxitA/T9169xWdIFLO1kA7icevFUlBM8YD1CzN0
 F09z+/wMQEvQEvEm9WlxEAuWTEOy7bs=
X-Proofpoint-GUID: 2UzPvjBFV9vfvm-GMEy9WFIfNBZYcA22
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17dade cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=p0WdMEafAAAA:8 a=VmIfKuac6x8Vn0DWkokA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 2UzPvjBFV9vfvm-GMEy9WFIfNBZYcA22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032
Received-SPF: pass client-ip=148.163.156.1; envelope-from=harshpb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 1774f2209b91274da1b83294a08ae1ab08995cd6:

  Merge tag 'misc-fixes-pull-request' of https://gitlab.com/berrange/qemu into staging (2026-12-04 08:23:27 -0800)

are available in the Git repository at:

  https://gitlab.com/harshpb/qemu.git tags/pull-ppc-for-11.2-rc4-20261208

for you to fetch changes up to 348c92bd441ae41422bb400780352321e29749ea:

  hw/scsi: send error response when descriptor validation fails (2026-12-08 15:47:56 +0530)

----------------------------------------------------------------
ppc-for-11.2 -rc4

One follow up fix for a security fix already merged:

* hw/scsi: send error response when descriptor validation fails
-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEa4EM1tK+EPOIPSFCRUTplPnWj7sFAmsX2m0ACgkQRUTplPnW
j7vyCw//XjIPOlr9XtaLVw1Sr+nCFJ4dFQDSDUu4kRxheXWKII7EMqfn2oS9Jx3r
gmSmaC52h9RDN1irpXyKAqttdH8jGSEOgR2RgxtvWdk0cbfl55v21/K2X6e+Rj7X
Tl4yMGDM7zemFmeiT7RNmMF4avkxCGg9XmI2WK+tiYSWj+RwYpKYFX6VoAVLVUv/
p1LABIWQkoKlW/vsuEscF4G4WTChmwGI5c9j8ZQlezXp7mZnReR1keK/gWUCAyns
ZL9A0Zr3hR4f3etOLQ+N5zklNjYwuAMGMCojjrxB6AhXZquY6mK5pFjnePvOs1Oc
cv7NYgxHAVkKS58Oy9OIcNfhTEjyEwWxcQPsuQHjp+7LFcBsEszE/1udeGkKWUtI
iAO6j5wWeir0X+9t11U8N17+nh2zThDoOEUu1fbMVLGI1ulkgp36r9UgC6Lt6AUp
eHy/lurkma4ow2xbjrPtVOZwpLvOOCUUWYoyl1AP8hLpRxkI77Lh/Fc0fom6X1yU
g5vra3ZuC6MvrmmrAuWiNL+XJSOAWLG9/DQrAImDnxXlq/YLe7nZDVrb+c92HGhT
z12tqAAkCpui0l9+CzPr5cMIuAbXMzbFU+cVjfxp1PBhe1QU9MP6lsAu82YMKBEp
aYJzCPHonh3tAf1iECTCqg3pIFw0rhjCXgmlipBmDXDhHJnw8g4=
=HRyJ
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Chinmay Rath (1):
      hw/scsi: send error response when descriptor validation fails

 hw/scsi/spapr_vscsi.c | 1 +
 1 file changed, 1 insertion(+)

