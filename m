Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C199606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prr/7gN5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HRcwa0m8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdaGZ-0007xn-96; Tue, 15 Dec 2026 16:40:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdaGW-0007xB-VQ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:40:56 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdaGV-0002Eq-8E
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:40:56 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLHTX63169006
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:40:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 17RnS+LdBa+AukI49WnM2V2Kjnn4e+Mty8lLA0I1g4Q=; b=prr/7gN5AM2MSQey
 l7xlq+NMEGDPG5EVI/yGODee9vxBIbBNXnby+LNJhT6mleJckrhmIfA5W9VzQOyR
 oIpS9K6CvECKMPHLMgJWFyYY8sQez8ug817a7fP0QVv6K3zWCpYNGj7SV9bu6SwR
 z0GZFGXCRWm86P5JK54uB48AShObC7N9k9ivzi3yOSoA0d3XpsrkDdDfqvNKn9FH
 UreF21GOSiODiUS2umS38Ehx2mklK8DJdlDBd8ruz3xGAEMu7qnYcm1y760fY46P
 BkuQETOM//d5GtcG2zgxJr6w2IQbdX9ujAo7PZwXie1ltqeJITY5Sx95SDPRYmDz
 X3AMIw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy9s51-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:40:53 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93909014c85so237297185a.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797370853; x=1797975653; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=17RnS+LdBa+AukI49WnM2V2Kjnn4e+Mty8lLA0I1g4Q=;
 b=HRcwa0m8L5F0YDjd4JepovNU50Asu9pchN7COkDZMMWE1wFoL4RvoyBmftt6B5aQUz
 4qrG2t+hz2H56TauFq+883HCHBlmZjyLQvlFfDpdocNZJz/wSZAKlbi03W1ULPWEdRRL
 oNzBn7hi94w6VJQPDaC6Yr6bzEzgFkdswV4a5OuaxFvsLtFZUUt72PbyASnxztBuo/iu
 0zQd+rTzQdUK5ynh/JBsvp/5bqcTDyzdpqZq/iKaq2Gblw73GlAb0zIWd3NDn++5TrhZ
 DsfitWdI2cqBBMKzmZrIKBZjy02EuDD/+2OH7SeHxBNbRpGAz0j+8+Z0vykuifw/OY77
 Notg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797370853; x=1797975653;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=17RnS+LdBa+AukI49WnM2V2Kjnn4e+Mty8lLA0I1g4Q=;
 b=Yx8sM/pfmN/x/5fS6gmUV6VvRvQM2GiVMbCL03sWAk46S5Gf90gjKxktMzFJonAt3A
 kOrsgQ3IQXZ0kxF90InYz3nxkhvGbTR/iCMI5YDOroKla55PAbQDa9dCsgkfmkKSKi5Y
 UgWAg5uEfM7LPFMXDzVn3nl8ihtB+hUz1TLrBnFkQwByLTf0l3frdLd8Z0qpfK0lsTeM
 l60lnVqFoOcxXivVdBuywnPVeKmULREKPoAdfdjpdJ+VJ8TznGqTk3J5SWNmeSrtHl19
 L9EsMKG8CWZyg5BhTNCkyuWMI039UoZGxLM3D2eS0NZoZs/ooBB11FYQMfUPCMEOaXT7
 P7tA==
X-Gm-Message-State: AB4q+uF7JIcV1leT1kCksQAK+//pkP0/TY6CNn7Hiuo2IaJRyYtUWWJo
 BX9SR79FoKzBMi1iIbqsQP93pUhpPNLMwnamIjDla5GM21cqlqfX8Tteujx+OgcEd6bbG95kzeX
 Cr8/yfL8d+65J3ymZYrhqE7/hOjEhyBZfzzbZeMWCk9PlIQLXci9r0zEZp1ADdCWFuvVN
X-Gm-Gg: AZFdTZdynezqaKRyvYAB2jVe+0cLb8sbRPFCoaRWbevKmQZR+PVuv2zAACbl1sPeSqd
 EZUoeIY4otwlqE1AVP0SNsO3thiAF9d9Srnw0RtplDyhCyjq4EFQGRtSVMTDCofA2CGiQNxSFap
 HyVcPJ3uIAcvUy9yfVWbSWQFsnbm6wuAqNbNnD+y3hvvqu0G3h1Qgeh5/5PF+vwmYBqe/RiUdZq
 ko2Q3rFL/E61GEQ8WoHdsCDigB9Lj4P6Utg6xp/63j62gV7ooS2Wd6T6RZxLd6jbVyc56fF2gwI
 iqqQHEB3/QEcJGoisKtqur34rpBTXHy24F904Z/Q8Q8Nki9RHPu7MNgkBLSPws1nbsFZhSQ5JV4
 yKJOClhrkSdUkn8s6VQ+WXA7OY3CQEM2ukqqTxKCsYQbzV0qUuMs+T0k1oxBQw6nUoJW3yc8ikd
 kCKbrmOOKVRd6AdLR9JccdNkLN
X-Received: by 2002:a05:620a:5405:10b0:949:7bb1:ac5a with SMTP id
 af79cd13be357-94d4762f932mr72253885a.16.1797370853155; 
 Tue, 15 Dec 2026 13:40:53 -0800 (PST)
X-Received: by 2002:a05:620a:5405:10b0:949:7bb1:ac5a with SMTP id
 af79cd13be357-94d4762f932mr72251185a.16.1797370852729; 
 Tue, 15 Dec 2026 13:40:52 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2b3dsm84247535e9.13.2026.12.15.13.40.51
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 13:40:52 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 1/2] hw/pci-host/pnv: Reject an invalid PHB version
Date: Tue, 15 Dec 2026 22:40:42 +0100
Message-ID: <20261215214043.72103-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215214043.72103-1-philmd@oss.qualcomm.com>
References: <20261215214043.72103-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b21b3e5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=CnagXfvYnoF3wH0sSkIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: dwmNZMBVrz-1HUHW6ydyACmryP3HJkEK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NiBTYWx0ZWRfX4G8Tb/4qTcTG
 RfHjYozzVYo0+bk2Q9wHiLAj6obVXwk/Y6oM3qBL8WV4AfwwTcy9AMAKW6LgOGuf2Q+5CYN3mJR
 IoQ7OprevsjZFFcZBhYepXG2DDj+wBIlHzmO8na8phA7Qm/+PrqEzt9Gxb2Su5wFdU3eHOXj9y0
 6MwWtkx8mDs7bmYeveGUN94908giZSIVM4/fBpKU2f4y4rAkbXKdG+tWdsAjTime/mnInUjtJx1
 HbNYUlSPgQelGI5yZ0IC2GA57DEAlNp1Eiljw8J24NOLfGPPbh97widZNpyhGIuYP6SXejhxfU1
 s9PR6nokxuQV+M8MOAGqF+Jn+0OB31QkyO4pUwoj3DK5JYLqfypY8fNw+LVbhVB4Ykw6mhclNLC
 /PwGaKhbIsKSR+UP7Jgz8fBfqlRofKd5Izngt+/Xwqp/u0R6W8Q9nIuWxlWmd12wIMPrTViwAD/
 ROwzQ60MEH/d8/4SGAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NiBTYWx0ZWRfX4sSQCsKaP1JM
 lNBpzcO0X19/mVh7M/4EdHjxecPymBQsPDPFYKWe9sUEFLZMkf5GvOoQIkSIZ6yKo1sQivzXi4H
 DrzWuFaso78xBUaCpDXVMkpJ8HTCl1c=
X-Proofpoint-GUID: dwmNZMBVrz-1HUHW6ydyACmryP3HJkEK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150086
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

pnv_phb_realize() only knows the PHB3, PHB4 and PHB5 versions
and hits g_assert_not_reached() for any other non-zero value.
Report an error instead.

Before:

  $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=6
  ERROR:../hw/pci-host/pnv_phb.c:132:pnv_phb_realize:
  code should not be reached

After:

  $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=6
  qemu-system-ppc64: -device pnv-phb,version=6: invalid PHB version 6

Fixes: e4e6db5283f7 ("ppc/pnv: add PnvPHB base/proxy device")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/pci-host/pnv_phb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/pci-host/pnv_phb.c b/hw/pci-host/pnv_phb.c
index 75f8b2a549b9..8695254c0607 100644
--- a/hw/pci-host/pnv_phb.c
+++ b/hw/pci-host/pnv_phb.c
@@ -129,7 +129,8 @@ static void pnv_phb_realize(DeviceState *dev, Error **errp)
         phb_typename = g_strdup(TYPE_PNV_PHB5);
         break;
     default:
-        g_assert_not_reached();
+        error_setg(errp, "invalid PHB version %u", phb->version);
+        return;
     }
 
     phb->backend = object_new(phb_typename);
-- 
2.55.0


