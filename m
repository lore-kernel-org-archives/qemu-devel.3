Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC7C606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CzQ2uk1R;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYSw687u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXiV4-00077H-I8; Sun, 29 Nov 2026 12:15:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xXiUl-00073b-5z
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:15:26 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xXiUh-0004J3-L8
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:15:22 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ATAM1MX3314175
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 17:15:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=aejtcg2J7PXCqnsvCiGCUM
 ZcJ+Ssr3vXS/79BF3ENIQ=; b=CzQ2uk1R9y/NOFElNRe8EFTI9w7T2Aotxz+WOJ
 pAp6FV3t7JOAqKftG61cuIaGLavHBwjME5l7+skwbZ9VfsVCsKVlIhlo3tH/iyHn
 7m8SJywNma2zeSPFc/yDrirnIGipfkBdcVYYtyWyzhWBh5+mYOdQQAO7Q/stEzNo
 lR+rpVE/7NplsoPY6vffqIsd931DejI7NvAARupcibp6qcmZK1+5n4KS3ewjEyIL
 inTvqCUd5z9jfwduJ2KmJ9Q1bYJX3tgJBkRjkGA+uv5YaGFeEcV31TJHrISDIvFv
 elj0XHIBTBNVqTD+3Dah24Y0Wr+2DIRQlWGtPGa+PgmTDHxw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gkh87-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 17:15:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-382af5cfc58so1693700eec.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 09:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795972512; x=1796577312; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aejtcg2J7PXCqnsvCiGCUMZcJ+Ssr3vXS/79BF3ENIQ=;
 b=CYSw687uVzFSmwUDXlajdcGXStzJvBp+OYBqTzhZU+rSnSutTJfb3wsAfYjBfdD1db
 hzkwKqB+dxZ4PAnv/sQywZzYmQacClkqgoYb44tiozotjks/1KvnJo4PGuYrYryCBI93
 F/CktYbyh7dYM994G7BxokvMVc8cU8Qep/KDFkwwVo6p7TSmHJm/hJbJjcUJU1n0GIBU
 ZOqtDr/Etrt/rx3/FCwyFWPEaQyj3zL5QlksM9TaIuam44eD5PBiFWuCNz23+FC1yjxb
 g8ry+P3VgNH0JPx4bQvWpKYkHXeBdCdzWsBMDXjFomZaX7PlBMlT4b9aewWUttDdcsAf
 S5DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972512; x=1796577312;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aejtcg2J7PXCqnsvCiGCUMZcJ+Ssr3vXS/79BF3ENIQ=;
 b=fCwCEeaRcbNOiUpW+iM3ckfu8kSFM7BUicaHVX5fZeaA6tux7rb+W7Kdu2ihmcaLrr
 t2uT9PjxwU9lVfpkyhTuQFICt5rfIolWx23Y8CkeVl0hbW/8HMaJkom+cA6N8RWdWIOi
 KLp7y6RdzjL3tJNRtOMuk2/Ia+Ao4ttNiec3d/Ys/pCPdE7OWPLNuC+mY0uCXU6WHhyD
 p0gELII53v6EM6A3oE8lKkAm31nwtdmuSuP/kyZEPWo/3n7py0fjuTlCxlJP0+Wy0QNn
 K1U13V1q48DVrC0/TMoRch4NkOV7g3hQPQ483nplOHpXFeRTOPazQUzEuDhPzspkJU/1
 5xeg==
X-Gm-Message-State: APuU4Z/z0lZan4MkFX30OfU042GbfU8NnzE281Iy2nE4aLmYno97ha/l
 R7aUivDgIC50FbrCSvHUevdaGg6nboflfoX8UYdQovgkKSAXOr/AW2uA1pwCuAzELn5esgLXZ/j
 8FV21CPzuN7n/3PVEndclBxH9oUEKxyUEVFx8uEA8SkA+DQC9hiN8jS2aKPOvKqC8/A==
X-Gm-Gg: AZFdTZdG1QcgLy8ehn1mZIBuj98bvsKS3UnJfGnBUYSisYS72mVGQw3S0X345zpID9S
 FVtIT6jZ2MLAXEtXTRDJ+Okql9aUZBhUHUsiw88hl1krxn993Ibkr+cojwSzbzGG3BFuzL52LUg
 9vF4t0A6nzx37P3TxVNIWavq9PHF9E51wW0AMTb3jLJiPHgSwk4f2RQnc4/wXBwRw41hsiao6C/
 wup3kvPKR0SzQvWKs8DytGEf0MMFa4O20d+o2aPLzaIlQGR6GQbHd6U1sNVLlkwDvvg/UVKS4ny
 SKNTvmlkm3/8AiN4rWjkOvHATspmpgUcy2M7GOmbLyJLOxHiZfyUeU8dCNYTKfMTryAb77M1skt
 sjc0LoMvAjFPOCAF6mwx1XWH8+u8Awi4ctJ1Uaiwb3LicxPsYu+tFdsy/6dJK526r6qgpRDjpe+
 WlvlFfpCkyVBkg1QWLjPiFBw==
X-Received: by 2002:a05:7300:1899:b0:386:b6e2:9fa1 with SMTP id
 5a478bee46e88-386b6e2a02fmr29764109eec.34.1795972512080; 
 Sun, 29 Nov 2026 09:15:12 -0800 (PST)
X-Received: by 2002:a05:7300:1899:b0:386:b6e2:9fa1 with SMTP id
 5a478bee46e88-386b6e2a02fmr29764062eec.34.1795972511456; 
 Sun, 29 Nov 2026 09:15:11 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672c6f31sm90456956eec.15.2026.11.29.09.15.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:15:10 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Ani Sinha <anisinha@redhat.com>, Brian Cain <brian.cain@oss.qualcomm.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>
Subject: [PATCH for-12.0 v3 0/5] dump, hexagon: add support for cores
Date: Sun, 29 Nov 2026 09:15:04 -0800
Message-Id: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0c5da1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BmgYcRIU7yPiCFNHKvoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA2OCBTYWx0ZWRfX2r76CXIu9tAN
 4TxZnvAbp3xcWyXBM+n+FjNBFO/ueDgRyxyIo3Efvs0OCCvjdyX0ScOaX0mbXWtsWB8DTMXSG3j
 iA7X+yIWVdCsgjmi25nuq7j2HUXMKT0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA2OCBTYWx0ZWRfX2MfSkfym8OBx
 VGJOMmgp0h98lPQZWMNjlP/DMC9fsOXc0dDFFlLkujQJ93HrtiDiCdCg2WG0bBj5zdG1wWhVEwz
 No+qiU3wHeb+NmuUQ9QVrxUkJ5y7yAB6vnQt3NLTfZYnxyYjWUPDh2u3Ar41yX+k/9YO1mA+3a/
 uWTl51Kqw2zwnJg0Oexc2qe1XV/gIGtIPmaM3FWW3g2IDEd+kNE4CRRlYZ6zKfK1w04h/BG3F7t
 eVK62Mr9rEO7+llQR3Ovv8r1PC/YEmrX4wMml+FISjkdA2eqKOYOh2iDXIVaNzxcg9wUKkigRtx
 xNnAy2FMweS4JdQ0A7u5LCPAdPG/rJiIQF43QezUx/iS/o1m7jFkdf3eUPvir1NrKpUJEerv2j+
 cLPxzofm7q6fXH3ATt8z0LRdknFXd267QsiLZ3dN+qtm3BAxv2fCiukP/snQITvFPJYt6Bwyk3l
 UEOl6AzYExuk+lI7pdg==
X-Proofpoint-ORIG-GUID: _rser6A0j-VWd_3dUyJ9zGEQ--gtkF0y
X-Proofpoint-GUID: _rser6A0j-VWd_3dUyJ9zGEQ--gtkF0y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290068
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QSBidWdmaXggYW5kIGltcGxlbWVudGF0aW9uIG9mIGNvcmUgZHVtcHMgZm9yIGhleGFnb24gbGlu
dXgtdXNlciBhbmQgc3lzZW11LgoKImZpeCBlX2Voc2l6ZSBpbiBFTEYgY29yZSBoZWFkZXJzIiBz
ZWVtZWQgbGlrZSBpdCBtaWdodCBub3QgYmUgYXBwcm9wcmlhdGUKZm9yIC1zdGFibGUsIHNvIEkn
dmUgbm90IHNwZWNpZmljYWxseSBhZGRlZCBpdCBhcyBhIENjL0ZpeGVzLiAgQ291bGQgaXQKY2F1
c2Ugc29tZSBpbmNvbXBhdGliaWxpdHk/ICBTZWVtcyBzYWZlciB0byBqdXN0IGxhbmQgaXQgZm9y
IGZ1dHVyZSByZWxlYXNlcy4KCkluIHYzOiBhZGRlZCBITVggbm90ZSB0byByZWNvcmQgSE1YIHN0
YXRlLgoKSW4gdjI6IHJlcGxhY2VkIGBpZiAoIWNwdS0+dGxiKWAgd2l0aCBhc3NlcnRpb25zIGlu
ICJkdW1wIHZlY3RvciBhbmQgc3lzCnJlZ3MgaW4gY29yZXMiIGFuZCAic3VwcG9ydCBFTEYgY29y
ZSBkdW1wcyIuCgp2MjogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvcWVtdS1kZXZlbC8yMDI2MTEy
NzIwMzIwOS40Mjc1Mi0xLWJyaWFuLmNhaW5Ab3NzLnF1YWxjb21tLmNvbS8KdjE6IGh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL3FlbXUtZGV2ZWwvMjAyNjExMjUxOTQ4NTUuMzE1NDg0NS0xLWJyaWFu
LmNhaW5Ab3NzLnF1YWxjb21tLmNvbS8KCkJyaWFuIENhaW4gKDUpOgogIGR1bXA6IGZpeCBlX2Vo
c2l6ZSBpbiBFTEYgY29yZSBoZWFkZXJzCiAgZHVtcDogbGV0IHRhcmdldHMgc2V0IGVfZmxhZ3Mg
aW4gdGhlIEVMRiBjb3JlIGhlYWRlcgogIGxpbnV4LXVzZXI6IGxldCB0YXJnZXRzIGFkZCBub3Rl
cyB0byBjb3JlIGR1bXBzCiAgdGFyZ2V0L2hleGFnb246IHN1cHBvcnQgRUxGIGNvcmUgZHVtcHMK
ICB0YXJnZXQvaGV4YWdvbjogZHVtcCB2ZWN0b3IgYW5kIHN5cyByZWdzIGluIGNvcmVzCgogaW5j
bHVkZS9ody9oZXhhZ29uL2hleGFnb25fdGxiLmggfCAgMTAgKwogaW5jbHVkZS9zeXN0ZW0vZHVt
cC1hcmNoLmggICAgICAgfCAgIDEgKwogbGludXgtdXNlci9oZXhhZ29uL3RhcmdldF9lbGYuaCAg
fCAgIDggKwogbGludXgtdXNlci9sb2FkZXIuaCAgICAgICAgICAgICAgfCAgIDkgKwogdGFyZ2V0
L2hleGFnb24vY29yZS1kdW1wLmggICAgICAgfCAgOTAgKysrKysrKysKIHRhcmdldC9oZXhhZ29u
L2NwdS5oICAgICAgICAgICAgIHwgICAyICstCiB0YXJnZXQvaGV4YWdvbi9pbnRlcm5hbC5oICAg
ICAgICB8ICAgOCArCiBkdW1wL2R1bXAuYyAgICAgICAgICAgICAgICAgICAgICB8ICAgNiArLQog
aHcvaGV4YWdvbi9oZXhhZ29uX3RsYi5jICAgICAgICAgfCAgMTcgKysKIGxpbnV4LXVzZXIvZWxm
bG9hZC5jICAgICAgICAgICAgIHwgIDE0ICsrCiBsaW51eC11c2VyL2hleGFnb24vZWxmbG9hZC5j
ICAgICB8ICAxNCArKwogdGFyZ2V0L2hleGFnb24vYXJjaF9kdW1wLmMgICAgICAgfCAxMjUgKysr
KysrKysrKysrCiB0YXJnZXQvaGV4YWdvbi9jb3JlX25vdGVzLmMgICAgICB8IDMzOCArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrCiB0YXJnZXQvaGV4YWdvbi9jcHUuYyAgICAgICAgICAg
ICB8ICAxNyArLQogdGFyZ2V0L2hleGFnb24vbWVzb24uYnVpbGQgICAgICAgfCAgIDIgKwogMTUg
ZmlsZXMgY2hhbmdlZCwgNjU2IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCiBjcmVhdGUg
bW9kZSAxMDA2NDQgdGFyZ2V0L2hleGFnb24vY29yZS1kdW1wLmgKIGNyZWF0ZSBtb2RlIDEwMDY0
NCB0YXJnZXQvaGV4YWdvbi9hcmNoX2R1bXAuYwogY3JlYXRlIG1vZGUgMTAwNjQ0IHRhcmdldC9o
ZXhhZ29uL2NvcmVfbm90ZXMuYwoKLS0gCjIuMzQuMQoK

