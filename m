Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06CD606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pk2U3Nq3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WyXHPXOl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0si-0002u3-IY; Wed, 16 Dec 2026 21:06:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sc-0002oT-F3
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:02 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sZ-00015h-VU
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:01 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNu5pt965458
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yFajUYY+ltGzIaq5VL6WrLXuGy8nLsHowwvxBw2ibD0=; b=pk2U3Nq3OHiVQGYv
 CMHGg+hX+5FdwxPU7KG3b0lAu/u2AWDPmAqyDBVNvS6KoOpZZNr6sKP3Qo7qCGtU
 X02BXNHweLntxv0r/siRgzCubwYdydvhqKmqnnTub9i3FkgUZ1uNH94L3ZYaDpWy
 MxqkF3rTL7Db+F+5FEW5fy7TiVkqrCbAxgR91y0oiq+XZlLw0DXuLLyGQtPveCK+
 TXpD9vYlkRRra25nUKHg1qnrCj3PgYhut6SkMGSIASqkSGqMcU9ZfuqLw/FOAa9r
 xUQ9xn9b10tkmZIv6b8pB9cYeXqCR+k6tOBG88WqRLdZxKUeEhd+XY7fhiqgJo3V
 noUOuA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbhx0v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso226969eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473147; x=1798077947; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yFajUYY+ltGzIaq5VL6WrLXuGy8nLsHowwvxBw2ibD0=;
 b=WyXHPXOl3S2tG+3tfQqNtw22khnklRWmZ+Qg7tUS0MJ+8Vj8y4jalkzvh4rt7ViNZi
 7/AuCGHZg0gF5KqIl2D7kqWGdPHv2wXfr97sAnH8/A97m1ztwIJhqbxHShn9h65/3pm8
 GwXiqxIuIBB/bhWF5Zc3FwFQMzUHuR9moYQskt7ZlrbIyLQyVXB8ZphwCekKM6JoHRA+
 RatP3W1N2TepCWvG2/SJqmWU4lCMIxxE0NJ33ntnbCobKSqcek/A6TqPnEg8n1LKWRmq
 mr8p5x/lBNHrX3ALS0voCaJ0pOeZwfY+gpW566KYCkmePohDxIZvhf3KvSHKp62X81Qa
 sk7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473147; x=1798077947;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yFajUYY+ltGzIaq5VL6WrLXuGy8nLsHowwvxBw2ibD0=;
 b=oblOhRb0/srO2ddWh7+qpaV9mT0dz1V4EuKm+gIL8P0occPaq+Zn0cAzPGwcaJX6rl
 RfLb24dI4q9abpQduFwvxDAlzuPheq4feKLH7rSpM7d5kkG5BemwWUOqTt7jkjJUd/6i
 qonVWLyRU2iYluX50QTNE9c9wVI/Xekcz2Ie76fN3EKOrljTsx0hH5UiRVbkwk5dkE55
 RslI+bo4yip/AQCTNHjtkPO8KJjlCShCLnZXc5/QQRiwjH3aRvdp87Pxnr0wsKQPGYRT
 MvmFVG8JehHmkDKu6s6FBH5Lj1ARpWdCVueheNg5keITTgxdXKm1ILwne3T/PrsxG6PF
 QQ5g==
X-Gm-Message-State: AB4q+uHusg50yvBuY7QZyBFP2fwcnmbPJRAElRraXuJCTjSksUjnXext
 mETVwILGWgyG0nXG7T6xb0DyMBBGpCgFlJeRXyr2mvPrXigd6hgR5+h6HoYw50fb6oHTWtZw3WO
 2UNiIs6ZSBJ5RsHl8/Ky8egbH2NBjmZ9/ENagmfPNjJAF7EdN2cNfaNaothg2p1LoZw==
X-Gm-Gg: AZFdTZcYLbgNAPi0mzn0X5A7WAn4QwamDK0HefXelIrrNs5UJYw8X3Dh9MpfzB52t1M
 Fg/oXetTcR19NeaYrVC5bDcjwNphI7dTJjBUWboZMjB72tYPYlVm2jkgLzgFGBD+wORalcN1IxC
 v9N34Iefl4/ZQ1XQNKaJRKL2NSzsv5bfV0boVoRnmF6uljZ5dAqwt0mCThesQJkFzLctS8rElHr
 f8CBpIBheL09BewHV1UVpNo9W1YpZc9vIZ4hqdEgyU4GbP3JvzH5gUzTi2eVmTVLOoOS6FUR2oA
 scy7NvZaBG2tcSH01ikSAAd9rEexHTLaAPuZcDeqSlHpn/ESXW1uP1t1J3pj30aiGsVCN+hmSxi
 8/rP2SdUN5kTEsJeY4mUMRUpuUukoZsA8VPt2Frjap6hg/4W5tg6LtoaUAugbcIRuxIrayl+WK5
 7fIEaLwxLCTkek+1sbdqSOsquVms6LCg+S
X-Received: by 2002:a05:693c:290b:b0:38a:4b1b:19e with SMTP id
 5a478bee46e88-38a7261e536mr252670eec.24.1797473147288; 
 Wed, 16 Dec 2026 18:05:47 -0800 (PST)
X-Received: by 2002:a05:693c:290b:b0:38a:4b1b:19e with SMTP id
 5a478bee46e88-38a7261e536mr252645eec.24.1797473146610; 
 Wed, 16 Dec 2026 18:05:46 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:45 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 21/35] docs/system/hexagon: document PMU and limitations
Date: Wed, 16 Dec 2026 18:04:49 -0800
Message-Id: <20261217020503.579134-22-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: 9As_RU_tjmQUUuUpYOY0WfFt63hoP96u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX1N9U/tafs26R
 RQvkO0T0Lj6PrzUcRd7XQ/PRYfgFwGziGgIae+v+nfUV/R87ihusWv9BCla2RRqIPojMp6h2FTG
 c/9h/+dv0pSVQvOD7Bm5WoGRGFoAMW8=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b23437c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=J0RjullpXTW1Yh16hb0A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 9As_RU_tjmQUUuUpYOY0WfFt63hoP96u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX0rKTrEPuoWfe
 KyJEqzFQK+VYm0CWTZrIytSa5mVFcaESz9kUKJMIbEIyOPz8sqluepDsctACmIkoofkZbFIrc3g
 0fuHfPgujWw8Dq0fY8i+c1OVaqkre44oCdC6sup4IDpdS4YhDoZAvyEBZjnsRidaPLKGblr+ILp
 86GUxdlhUeI/hAEdVsfgicIYRfjLMd2ro1tAbsRJZgsx5zAuN5t4Kq+RUJvhgiGaKDOCamqER4q
 uyr3YkuPNd3z5SgWN3JxG1mKmtvmOfgHJgy+jNO09s5w/wjW44S9TS6PRlWGuDSbe8aVG0ExWlY
 b+mVUxw5zVpXzPTe3zf+0NlJEoWOhzZ1R0PU3Om0K/Pn8lH6S7VfKKbMlvotyC5OPutlfx2wpWT
 FJxo8WVGxogjy7/xucbwCvYtPktkn/fRpqRZNV8k7Sv2F6+N6ZuT4EQgtJ8I+GrEAgPGUfufkY1
 qKcTvz6A1RJEIRx1WMA==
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGVzY3JpYmUgdGhlIFBNVSByZWdpc3RlcnMsIHdoaWNoIGtpbmRzIG9mIGV2ZW50cyBhcmUgY291
bnRlZCwgYW5kIHRoZQptYWluIGxpbWl0YXRpb25zIG9mIGNvdW50aW5nIGZyb20gYSBmdW5jdGlv
bmFsIGVtdWxhdG9yLgoKUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJv
dXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4u
Y2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIGRvY3Mvc3lzdGVtL2hleGFnb24vZW11bGF0aW9u
LnJzdCB8IDM0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCAzNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZG9jcy9zeXN0ZW0vaGV4YWdvbi9lbXVs
YXRpb24ucnN0IGIvZG9jcy9zeXN0ZW0vaGV4YWdvbi9lbXVsYXRpb24ucnN0CmluZGV4IDQxYTlh
ODQ2N2Y5Li5iMjY0OWUxNjY3OCAxMDA2NDQKLS0tIGEvZG9jcy9zeXN0ZW0vaGV4YWdvbi9lbXVs
YXRpb24ucnN0CisrKyBiL2RvY3Mvc3lzdGVtL2hleGFnb24vZW11bGF0aW9uLnJzdApAQCAtMzMs
MyArMzMsMzcgQEAgSFZYIHVzZXMgMTI4LWJ5dGUgdmVjdG9yczsgNjQtYnl0ZSBtb2RlIGlzIG5v
dCBpbXBsZW1lbnRlZC4KIFNlZSA6ZG9jOmAuLi8uLi9kZXZlbC9oZXhhZ29uLXN5c2AgYW5kCiA6
ZG9jOmAuLi8uLi9kZXZlbC9oZXhhZ29uLWwydmljYCBmb3Igc3lzdGVtLXJlZ2lzdGVyLCBUTEIs
IGFuZCBpbnRlcnJ1cHQKIGRldGFpbHMgcmVsZXZhbnQgdG8gT1MgYW5kIGZpcm13YXJlIGF1dGhv
cnMuCisKK1BlcmZvcm1hbmNlIE1vbml0b3JpbmcgVW5pdCAoUE1VKQorLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLQorCitFdmVyeSBIZXhhZ29uIHN5c3RlbSBtYWNoaW5lIGhhcyBh
IFBNVSB3aXRoIDEyIGV2ZW50IGNvdW50ZXJzIChgYFBNVUNOVDBgYAordG8gYGBQTVVDTlQxMWBg
KSwgc2VsZWN0ZWQgdGhyb3VnaCBgYFBNVUVWVENGR2BgLCBgYFBNVUVWVENGRzFgYCwKK2BgUE1V
RVZUQ0ZHMmBgIGFuZCBgYFBNVUNGR2BgLiBUaGUgYGBHUE1VQ05UYGAgYW5kIGBgVVBNVUNOVGBg
IGFsaWFzZXMgYXJlCityZWFkYWJsZSB3aGVuIGBgU1NSLlBFYGAgaXMgc2V0LiBDb3VudGluZyBp
cyBlbmFibGVkIGJ5IGBgU1lTQ0ZHLlBNYGA7IHdoaWxlCitpdCBpcyBjbGVhciwgbm8gY291bnRp
bmcgY29kZSBpcyBnZW5lcmF0ZWQsIHNvIGFuIGlkbGUgUE1VIGNvc3RzIG5vdGhpbmcuCisKK09u
bHkgZXZlbnRzIHRoYXQgZm9sbG93IGZyb20gZGVjb2RpbmcgYW5kIGNvbW1pdHRpbmcgcGFja2V0
cyBhcmUgY291bnRlZDoKKworLSBjb21taXR0ZWQgcGFja2V0cywgaW4gdG90YWwgYW5kIHBlciBo
dyB0aHJlYWQKKy0gc2NhbGFyIGxvYWRzLCBzdG9yZXMgYW5kIG1lbW9wcworLSBIVlggcGFja2V0
cyBhbmQgdGhlIEhWWCBBTFUsIG11bHRpcGx5LCBzaGlmdCBhbmQgcGVybXV0ZSBpbnN0cnVjdGlv
bnMKKy0gSExYIHBhY2tldHMsIGxvYWRzLCBzdG9yZXMgYW5kIHRoZSBITFggZXhlY3V0aW9uIHNs
b3RzCisKK1doZW4gZ3Vlc3RzIHNlbGVjdCBvdGhlciBldmVudHMgdGhlIGNvdW50ZXIgZG9lcyBu
b3QgYWR2YW5jZS4KKworTGltaXRhdGlvbnMKK15eXl5eXl5eXl5eCisKKy0gVGhlIGhhcmR3YXJl
IHRocmVhZHMgb2YgYSBtYWNoaW5lIHNoYXJlIG9uZSBiYW5rIG9mIGNvdW50ZXJzLiBFdmVudHMg
dGhhdAorICBoYXZlIG5vIHBlci10aHJlYWQgdmFyaWFudCBhcmUgc3VtbWVkIGFjcm9zcyBhbGwg
dGhyZWFkcy4KKy0gYGBQTVVDRkdgYCB0aHJlYWQgbW9kZSBhbmQgYGBQTVVTVElEYGAgZmlsdGVy
aW5nIGFyZSBzdG9yZWQgYW5kIHJlYWQgYmFjaworICBidXQgbm90IGFjdGVkIG9uLgorCitGb3Ig
dGhlIGZ1bGwgZXZlbnQgbGlzdCBhbmQgcmVnaXN0ZXIgbGF5b3V0LCByZWZlciB0byB0aGUKK2BI
ZXhhZ29uIFY4NSBQTVUgRXZlbnRzIHJlZmVyZW5jZQorPGh0dHBzOi8vZG9jcy5xdWFsY29tbS5j
b20vZG9jLzgwLU4yMDQwLTYwL3RvcGljL3BtdS1ldmVudHMuaHRtbD5gXywgdGhlCitgSGV4YWdv
biBWODUgSFZYIFBNVSBFdmVudHMgcmVmZXJlbmNlCis8aHR0cHM6Ly9kb2NzLnF1YWxjb21tLmNv
bS9kb2MvODAtTjIwNDAtNjEvdG9waWMvaHZ4LXBtdS1ldmVudHMuaHRtbD5gXyBhbmQsCitmb3Ig
dGhlIEhMWCBldmVudHMsIHRoZSBgSExYIHJlZmVyZW5jZSBtYW51YWwKKzxodHRwczovL2RvY3Mu
cXVhbGNvbW0uY29tL2RvYy84MC1OMzA0MC0yMy90b3BpYy9obHguaHRtbD5gXy4KLS0gCjIuMzQu
MQoK

