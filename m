Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8053606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oTfiSKD9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rgsp/9s7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0tW-0003vn-1k; Wed, 16 Dec 2026 21:06:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sv-000365-C2
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0st-0002YB-B5
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:21 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNu5pv965458
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 H4DAurKt5k3sHe0szYILs2HpsY7BEMdOkDqJQ0qqW7E=; b=oTfiSKD9HeTY0hen
 wOO/KBnXIq57n8hm73yyj52oLtL8ZPBNmES4O05jlPRWiYxLyHd0hnJ7NSNJkUZy
 iVhMNRKg42z/y/OSoosybNYtaY0YgtH9ATquol+LwWnTy7ujFdUz+d0n3T3T9eSv
 ViE5G/clc37ZQuWxauTGJAsPjnJXD8TrjJC2ujwgUUJ1I+haD5quqG72f0kx2B4D
 94JtoMUiVBMOM7zYcSHsM11E9g9SnJxCqBGRzNttu8ThdwUWU64xkz8wUwXhw2sr
 ClNKUvkIgg1l5d+fY/1lLwDWJ72Q3zH4qmD7nJYDZrETK5V++pvqe6Wxv1a7EJfS
 FI7ynQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbhx2e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:07 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38a489564e1so236178eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473167; x=1798077967; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=H4DAurKt5k3sHe0szYILs2HpsY7BEMdOkDqJQ0qqW7E=;
 b=Rgsp/9s7STr0c8TCTvA+89m5rJ/fJEeRU8HPstkm10eap5bvmQCeWP5ocuPHbWHCFw
 iivBYZ2tELwB87Rhsx7um7HAj3SWmce/bvTzVtGcvUxmVwzQCBZEiqGZR0GWVk5ONyKl
 zbXTTZr4eNssjVuUcWLUBVQgifv24IGNtp77mWETci9ITi+lBRgBkzRgt2NSESlTOb/y
 h8o7INAyIQMFiBC8WzK1wJR+afv9/k2A8SI5H9+N3SEMewxkz05LZQG4NxQ5LUOyJUzk
 XwKSTx9RGIGomcelta1Cq6xjRnDo6MBVn+KSq+1U02w1uIMTBmnHo/nDm8SD2fbfo+Vv
 gf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473167; x=1798077967;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H4DAurKt5k3sHe0szYILs2HpsY7BEMdOkDqJQ0qqW7E=;
 b=h+S4B4qWZpZRfIA+mlEM47TbTq78q+SAC+TziQkiXu2+nkPVvnjZ2TH2mZspK3yFsR
 /5WcjxzVzoq3y9JJHJ9Q3mH56XR5pqZvzeejiVvRRbbZk5/z1+J8FDGeVfaxr2VjnvGF
 m1eABQzTYGKWQzb7c40189KX63HqUb10H5X7njoRqoPeI6t/S9cHvUb5lmBxEm2KfNH/
 eOT0M/i2wGXbJQEiTlE2FO6uWI3SzNDaTo8lX7Yxx1WPIA3FP9k0gQfv4hgkH1o9e8M4
 8QJYvxbDU4QUbcci+fTh0DAlkgbHuJL4OxcceCgIpX0jDp+wk+14XUOHh3xEkvjUeXY0
 +/eQ==
X-Gm-Message-State: AB4q+uHsN1L4tl0bWJjkyoBysdU6bGzWt4CluIVjNd43JiEHyuCqh2Lh
 lI7vx8viXEZ8eBoXF7nlgAB5rjPb4A/8Z7K5VHan98WsyaCaYHOwyQz4O1xwtWndSN7aXjgepqy
 D+0qtFrjeaD3TJqgep4Q7Zj38CwHDPlYEK/4gvgBFvejUn5myTVyCve4OE3f5ICx41w==
X-Gm-Gg: AZFdTZcHtczYBR4rjcMMtQEcTARSwSPI/rdtw49/CFyzPTFPJE2YVK1zxizsgaPAGCi
 ArjuxugY4CYCW9xPHWSEL3CBg92za/bkDhxzHLJHn8eX+C0MX1WDhL8naDMsKDlgxzLY8IupEFJ
 zskKJlv52YJgbmUUqbZW45U7Mhg0DEk94oQiY2YQw6G9iTMTFodxWbJ0fLCUrk01tLiLkF48Qk2
 BTp4fyrtEu/zEtT9QvkUczXex8N5wFWGeQgKaby5wC+Gxugheoy12/Q1kdCvH8iHCebpPRt6NhU
 DMirfFOXRy4v+OJ1q6zlN6yOtzIdRffhHbYjh+mtSLa1JcvbDrecGgdcEern2N1SS6g+Zdks566
 nRfkTYbsqkc1QS/VLiLgTCTQsBRAFbR1S1KBTo48INtEcDq40rpW9fDkmlE2LKeMY8WZrmFVIWH
 DBofrcC8ITn58Ovp9H1Ff1u2emfXA/DUuj
X-Received: by 2002:a05:7300:72c6:b0:38a:5f34:8cfc with SMTP id
 5a478bee46e88-38a722245b9mr308212eec.2.1797473166906; 
 Wed, 16 Dec 2026 18:06:06 -0800 (PST)
X-Received: by 2002:a05:7300:72c6:b0:38a:5f34:8cfc with SMTP id
 5a478bee46e88-38a722245b9mr308176eec.2.1797473166210; 
 Wed, 16 Dec 2026 18:06:06 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.06.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:06:05 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 32/35] pc-bios: install and document the minivm firmware
Date: Wed, 16 Dec 2026 18:05:00 -0800
Message-Id: <20261217020503.579134-33-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: nJCnpLzc3tdWo1SoYA_2bt-kPypTyT_F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX1faZXBU8GxhK
 lgpahsFdVG9mpH3Ffi1KvLwcOr09mg2e9+JzcI9OTTdAiPNAB19NTUwOdJzfJDlMeGJz6tyZFfY
 Ikxcuw75uShRaSocCjl24XfK6afI2GM=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b23438f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=hXv5TYjIVEqEmmmGEeEA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: nJCnpLzc3tdWo1SoYA_2bt-kPypTyT_F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX/ncKJ6aT3Rt0
 2J1MAJtIWAweSCqYpTkKKF6tcb3PbhcSM4CX53dVTeG7lDFblCF84LGdC96RneseJ0WbfHwf90a
 R7byKK3vDwmT18w6HcTYiBmFP9yrRa1WzcIFrm2ER0pMU0+gxkMwZNxgY5rywmQtr+uSF25zh2G
 QTmvVrFCq5haugtAH2Wlr3v+QbcGId3FIUTbOqcYh9c7UHxsU2JcWiJ1W9LOd3uU3B5g1Up0qRM
 Aw/Iffrd6IJrLMTsiv2cvxl6Ai8XdwUUUp6kp0rhUwaZYoaNk761qiB365wJFKh1rP9hj3dTnpQ
 ioI1qmHdViKLfplUaTEYPyuVehde54R9pqV+4nCWI1ZoXhs8J2Cy0XptrjP2RguCidNCFn/uUz6
 8NY8tbQYxYP+PnTx2mHRMOQyEYiFuRJYMkXh1uw9wLRF9+976yJQC306/ZrgB/dJJguLjMJSIMG
 KWM6mdhZ4/zEWGVOxDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170008
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZpZXJAb3NzLnF1YWxj
b21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNv
bW0uY29tPgotLS0KIHBjLWJpb3MvUkVBRE1FICAgICAgICAgICAgICAgICAgICAgfCAgNCArKysr
CiBwYy1iaW9zL2hleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0IHwgMzAgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrCiBwYy1iaW9zL21lc29uLmJ1aWxkICAgICAgICAgICAgICAgIHwgIDcg
KysrKysrKwogMyBmaWxlcyBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAx
MDA2NDQgcGMtYmlvcy9oZXhhZ29uLW1pbml2bS1saWNlbnNlLnR4dAoKZGlmZiAtLWdpdCBhL3Bj
LWJpb3MvUkVBRE1FIGIvcGMtYmlvcy9SRUFETUUKaW5kZXggNjYxZmVkZGYzYWMuLjE1Y2MxMTZj
Y2ZhIDEwMDY0NAotLS0gYS9wYy1iaW9zL1JFQURNRQorKysgYi9wYy1iaW9zL1JFQURNRQpAQCAt
OCw2ICs4LDEwIEBACiAgIHZpYSAibWFrZSAtQyByb21zIGhleGFnb24tPG1hY2hpbmU+Ii4gIEgy
IGlzIGRpc3RyaWJ1dGVkIHVuZGVyIHRoZSB0ZXJtcwogICBnaXZlbiBpbiAiaGV4YWdvbi1oeXBl
cnZpc29yLWxpY2Vuc2UudHh0Ii4KIAorLSBoZXhhZ29uX21pbml2bV88bWFjaGluZT4gYXJlIG1p
bml2bSwgYSBIZXhhZ29uIFZpcnR1YWwgTWFjaGluZSBtb25pdG9yLgorICAoc3JjIGh0dHBzOi8v
Z2l0bGFiLmNvbS9xZW11LXByb2plY3QvaGV4YWdvbk1WTSkuCisgIG1pbml2bSBpcyBkaXN0cmli
dXRlZCB1bmRlciB0aGUgdGVybXMgaW4gImhleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0Ii4KKwog
LSBUaGUgVkdBIEJJT1MgYW5kIHRoZSBDaXJydXMgVkdBIEJJT1MgY29tZSBmcm9tIHRoZSBMR1BM
IFZHQSBiaW9zCiAgIHByb2plY3QgKGh0dHA6Ly93d3cubm9uZ251Lm9yZy92Z2FiaW9zLykuCiAK
ZGlmZiAtLWdpdCBhL3BjLWJpb3MvaGV4YWdvbi1taW5pdm0tbGljZW5zZS50eHQgYi9wYy1iaW9z
L2hleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0Cm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAw
MDAwMDAwMDAwLi4xNWJlYTE0MjA1ZQotLS0gL2Rldi9udWxsCisrKyBiL3BjLWJpb3MvaGV4YWdv
bi1taW5pdm0tbGljZW5zZS50eHQKQEAgLTAsMCArMSwzMCBAQAorCitDb3B5cmlnaHQgKGMpIDIw
MTMsIFRoZSBMaW51eCBGb3VuZGF0aW9uLiBBbGwgcmlnaHRzIHJlc2VydmVkLgorCitSZWRpc3Ry
aWJ1dGlvbiBhbmQgdXNlIGluIHNvdXJjZSBhbmQgYmluYXJ5IGZvcm1zLCB3aXRoIG9yIHdpdGhv
dXQKK21vZGlmaWNhdGlvbiwgYXJlIHBlcm1pdHRlZCAoc3ViamVjdCB0byB0aGUgbGltaXRhdGlv
bnMgaW4gdGhlCitkaXNjbGFpbWVyIGJlbG93KSBwcm92aWRlZCB0aGF0IHRoZSBmb2xsb3dpbmcg
Y29uZGl0aW9ucyBhcmUgbWV0OgorCisgICAgKiBSZWRpc3RyaWJ1dGlvbnMgb2Ygc291cmNlIGNv
ZGUgbXVzdCByZXRhaW4gdGhlIGFib3ZlIGNvcHlyaWdodAorICAgICAgbm90aWNlLCB0aGlzIGxp
c3Qgb2YgY29uZGl0aW9ucyBhbmQgdGhlIGZvbGxvd2luZyBkaXNjbGFpbWVyLgorICAgICogUmVk
aXN0cmlidXRpb25zIGluIGJpbmFyeSBmb3JtIG11c3QgcmVwcm9kdWNlIHRoZSBhYm92ZSBjb3B5
cmlnaHQKKyAgICAgIG5vdGljZSwgdGhpcyBsaXN0IG9mIGNvbmRpdGlvbnMgYW5kIHRoZSBmb2xs
b3dpbmcgZGlzY2xhaW1lciBpbiB0aGUKKyAgICAgIGRvY3VtZW50YXRpb24gYW5kL29yIG90aGVy
IG1hdGVyaWFscyBwcm92aWRlZCB3aXRoIHRoZQorICAgICAgZGlzdHJpYnV0aW9uLgorICAgICog
TmVpdGhlciB0aGUgbmFtZSBvZiB0aGUgTGludXggRm91bmRhdGlvbiBub3IgdGhlIG5hbWVzIG9m
IGl0cworICAgICAgY29udHJpYnV0b3JzIG1heSBiZSB1c2VkIHRvIGVuZG9yc2Ugb3IgcHJvbW90
ZSBwcm9kdWN0cyBkZXJpdmVkCisgICAgICBmcm9tIHRoaXMgc29mdHdhcmUgd2l0aG91dCBzcGVj
aWZpYyBwcmlvciB3cml0dGVuIHBlcm1pc3Npb24uCisKK05PIEVYUFJFU1MgT1IgSU1QTElFRCBM
SUNFTlNFUyBUTyBBTlkgUEFSVFknUyBQQVRFTlQgUklHSFRTIEFSRQorR1JBTlRFRCBCWSBUSElT
IExJQ0VOU0UuICBUSElTIFNPRlRXQVJFIElTIFBST1ZJREVEIEJZIFRIRSBDT1BZUklHSFQKK0hP
TERFUlMgQU5EIENPTlRSSUJVVE9SUyAiQVMgSVMiIEFORCBBTlkgRVhQUkVTUyBPUiBJTVBMSUVE
CitXQVJSQU5USUVTLCBJTkNMVURJTkcsIEJVVCBOT1QgTElNSVRFRCBUTywgVEhFIElNUExJRUQg
V0FSUkFOVElFUyBPRgorTUVSQ0hBTlRBQklMSVRZIEFORCBGSVRORVNTIEZPUiBBIFBBUlRJQ1VM
QVIgUFVSUE9TRSBBUkUKK0RJU0NMQUlNRUQuIElOIE5PIEVWRU5UIFNIQUxMIFRIRSBDT1BZUklH
SFQgT1dORVIgT1IgQ09OVFJJQlVUT1JTIEJFCitMSUFCTEUgRk9SIEFOWSBESVJFQ1QsIElORElS
RUNULCBJTkNJREVOVEFMLCBTUEVDSUFMLCBFWEVNUExBUlksIE9SCitDT05TRVFVRU5USUFMIERB
TUFHRVMgKElOQ0xVRElORywgQlVUIE5PVCBMSU1JVEVEIFRPLCBQUk9DVVJFTUVOVCBPRgorU1VC
U1RJVFVURSBHT09EUyBPUiBTRVJWSUNFUzsgTE9TUyBPRiBVU0UsIERBVEEsIE9SIFBST0ZJVFM7
IE9SCitCVVNJTkVTUyBJTlRFUlJVUFRJT04pIEhPV0VWRVIgQ0FVU0VEIEFORCBPTiBBTlkgVEhF
T1JZIE9GIExJQUJJTElUWSwKK1dIRVRIRVIgSU4gQ09OVFJBQ1QsIFNUUklDVCBMSUFCSUxJVFks
IE9SIFRPUlQgKElOQ0xVRElORyBORUdMSUdFTkNFCitPUiBPVEhFUldJU0UpIEFSSVNJTkcgSU4g
QU5ZIFdBWSBPVVQgT0YgVEhFIFVTRSBPRiBUSElTIFNPRlRXQVJFLCBFVkVOCitJRiBBRFZJU0VE
IE9GIFRIRSBQT1NTSUJJTElUWSBPRiBTVUNIIERBTUFHRS4KZGlmZiAtLWdpdCBhL3BjLWJpb3Mv
bWVzb24uYnVpbGQgYi9wYy1iaW9zL21lc29uLmJ1aWxkCmluZGV4IDA1Y2IyZDQwZDljLi5lYmMz
OWViZmQ5OSAxMDA2NDQKLS0tIGEvcGMtYmlvcy9tZXNvbi5idWlsZAorKysgYi9wYy1iaW9zL21l
c29uLmJ1aWxkCkBAIC03NSw2ICs3NSwxMiBAQCBibG9icyA9IFsKICAgJ2hwcGEtZmlybXdhcmU2
NC5pbWcnLAogICAnaGV4YWdvbl9ib290ZXJfcWNzNjQ5MF9jZHNwJywKICAgJ2hleGFnb25fbG9h
ZGxpbnV4X3FjczY0OTBfY2RzcCcsCisgICdoZXhhZ29uX21pbml2bV9xY3M2NDkwX2Nkc3AnLAor
ICAnaGV4YWdvbl9taW5pdm1fc204OTc1X25zcCcsCisgICdoZXhhZ29uX21pbml2bV9zYTg3NzVw
X2Nkc3AnLAorICAnaGV4YWdvbl9taW5pdm1fc2M4NDgweHBfbnNwMCcsCisgICdoZXhhZ29uX21p
bml2bV9zYTg3OTdwX25zcDAnLAorICAnaGV4YWdvbl9taW5pdm1fc2ltJywKICAgJ2hleGFnb25f
Ym9vdGVyX3NtODk3NV9uc3AnLAogICAnaGV4YWdvbl9sb2FkbGludXhfc204OTc1X25zcCcsCiAg
ICdoZXhhZ29uX2Jvb3Rlcl9zYTg3NzVwX2Nkc3AnLApAQCAtODQsNiArOTAsNyBAQCBibG9icyA9
IFsKICAgJ2hleGFnb25fYm9vdGVyX3NhODc5N3BfbnNwMCcsCiAgICdoZXhhZ29uX2xvYWRsaW51
eF9zYTg3OTdwX25zcDAnLAogICAnaGV4YWdvbi1oeXBlcnZpc29yLWxpY2Vuc2UudHh0JywKKyAg
J2hleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0JywKICAgJ29wZW5zYmktcmlzY3YzMi1nZW5lcmlj
LWZ3X2R5bmFtaWMuYmluJywKICAgJ29wZW5zYmktcmlzY3Y2NC1nZW5lcmljLWZ3X2R5bmFtaWMu
YmluJywKICAgJ25wY203eHhfYm9vdHJvbS5iaW4nLAotLSAKMi4zNC4xCgo=

