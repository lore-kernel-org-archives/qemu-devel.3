Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F78C606A329
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n4FIUY5h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UzWJwlkQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc11I-000284-SC; Fri, 11 Dec 2026 08:50:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xc11G-00026c-Nl
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:50:42 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xc11E-0007pR-NT
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:50:42 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pDNG2380360
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:50:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wbnP9ferFvfey9gk7aaj8oZBHLlPQzytPbGPfTn2d/w=; b=n4FIUY5hLKlT5GlB
 0cFrArDQCyw3dr0eesGfaAX3muIzKDv+lGWkyb2l4ebqccuTDXUFysJ8XvD8YH1/
 PN0tBqKeC6FKeTZtf2KVhk4i9cVMaaO725bIgyezBGe46GvpJ68DBZORAV6JDnjN
 tn3OfNLrDEBvKql2M8HmqAuNPYm203S8NKzL0YOQdPthA5QfTrdZ8NM52w2tN6Q0
 yYOY+N/NsmXUZ1eFdxwYSHtK1BMr11oHmngst/L3G+ceuKqcpXtAot1nyLPyhio0
 0/RF7xsx4cOed7kypQFkaK96TVzd5SVeuyPZ8TiI+iOj4UI/zoMU636Rr6VbDIRC
 2mJ4hg==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com
 [209.85.210.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbam29-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:50:38 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id
 46e09a7af769-8645199e265so892438a34.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796997038; x=1797601838; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wbnP9ferFvfey9gk7aaj8oZBHLlPQzytPbGPfTn2d/w=;
 b=UzWJwlkQSvnoL9bD0DHOJjkcfSX1WAODIVNwt4l9WHvkQVfqToUScdd2qbmv3ZCoqu
 j3Am+VJ2T+fLIAWpueory4Nv0GfOuwa2bif/Xn202bmEksEkz/QelIVaTWKpPAWYrCWr
 luJsydehCk1IceGvfPiixlGArkOXvJZelRsU2CvIn23Mn9bXzBm67axf30I517Wkl+MA
 9FVwhf42N4wJvRCFceerAnkKi463gVNRM58L1ubqfJSrDYCFFg67zuyggV4iDtUrz01R
 F6AUBv14aTEPycH4ojqS5hYHW45IcG8DERz+HR0wE0h+MAanD3zRDqMoMBzBDy5p4eFj
 gs4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796997038; x=1797601838;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wbnP9ferFvfey9gk7aaj8oZBHLlPQzytPbGPfTn2d/w=;
 b=2ylBRTyz9Fn45s6D7rSTuF9JMlvSSAh+Oufc83Fu0s80v3aiB8Ss1sdUen+JLehgWY
 HaZjklT6w3qZzk2tEbIPuyHmiqSxRoaZKjdJeMUn11tjT/T/yy5aGHdrtb3hAgvRiD61
 yzRgQaOQVlwU9BzhwvsI8GTG0VrqXRSpLpG5oYZtZb3f+qDQOzPNHQce6DtRCchwQmy4
 Oz0baSPJxqdNNpanoK7xh4kUCmFvlG9sq5YeBLEBmFww8vVArhI9GWnaD8g4juMRNDJq
 8bdljizz80DVOMtmes2wndUHHqVU/kalyp7yUFMHBYzFLcC2jHSlqJ9AJK2V1oxGUrrP
 HXQQ==
X-Gm-Message-State: APuU4Z+wwKVbg+M/grQ3e73Pf/pgmcTSGf8JM0glXlEa+QySKUzpWFVt
 g4bEG455S8HkPAzVAI240UAyjFgvPsTXQnA5d5ItECv/RiX3ayGoPrkeQuDwBisxt48dlL2rZYf
 ePKVtL3h5F2Ij17TNinmQIoP2h0lDbGHBA9WGqSCHn0dlyrQQ96iSnVRSC+LR+syn2A==
X-Gm-Gg: AZFdTZeytdjdqC0Lw9weTa08UwfSS6qvoGmPyxIcWiZFnn23knvwzKk6B7UInnl3SbB
 EO67R4ZFl+cwNPlQYk8dJL0+oE8PUNMr9kWCFOGg/3F1qoaHzA2YIzb0UTG3jtIZxzk02zS6UtD
 qtj7Rnks2cj2YYDnkCJTDwsqSAMar05fBSyTTaQWbi0omuiOu0lKf2uN2yInXHxILnNMGhdxmLB
 MNtPAgpAI9b7j0Km15JJ3ko/2A4BhYpT9f7MQP6FNxw4bPORULLGUvYGnZ46AVNWqzc/rSmGNwz
 GQD1q+N9e9+DvUqqzsUteHQRh5z8Gqd/wkV39aoJILsfN2r5JRCj5dSWfmQZCh2bmMBGzA9zg8i
 ydt/KEP4u7XRiGsc9lryqscpHHh844XCdHumtgRsUKbe4TpFgJOFqpk7bNoEkSm268Tz1NOCsPL
 lteFHYMFNk0z+LRQ84ivG++A==
X-Received: by 2002:a05:6820:f028:b0:71b:4a42:68bc with SMTP id
 006d021491bc7-71c4cfac1f7mr1784117eaf.70.1796997037779; 
 Fri, 11 Dec 2026 05:50:37 -0800 (PST)
X-Received: by 2002:a05:6820:f028:b0:71b:4a42:68bc with SMTP id
 006d021491bc7-71c4cfac1f7mr1784097eaf.70.1796997037311; 
 Fri, 11 Dec 2026 05:50:37 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5069c0d7sm1944744eaf.1.2026.12.11.05.50.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:50:36 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, Michael Lund <mlund@qti.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 1/1] target/hexagon: make SSR.CFI writable from v83
Date: Fri, 11 Dec 2026 05:50:32 -0800
Message-Id: <20261211135032.2476527-2-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211135032.2476527-1-brian.cain@oss.qualcomm.com>
References: <20261211135032.2476527-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX19QcKdlzkENo
 twZ9gC1W7KqS5SR8DikRla64M4X5kpkfP5/CL1VghfwHBMgtNK4tjY39G/ARTtoZ8uVYZ0OK49+
 u5cegSszvbxcDH7Oi5Cx+JTxnJXt6r0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX3Ce8LRf56IZF
 uyjYb2eq0rBeHJwJLpp36ndu5/dSo5HdXN133xpjh/0KqC3SLgb3vTcyYDX3Bxl2CeMmvIaHL47
 X7WoBIPVxXCVb75MlmirtxgJZZdKh4puCmYA2mxyL40eItTMz7DmK0HWkddqx0CtCMuYZEQ3YCQ
 vs3vfOMWUFOP462sq3lsmeXhFFWEo7CSPe1ONfpKP9PkhIfAReLs8HjIL1IVMxqT/Txe+W/NuuW
 ZM/b6c/PX736/lu17ZglBj2HZtkKkr6FHxEQcntjHVeuUIp8ReW6xlPRQ3dy8hHBp9xLzJop469
 4WrBQJh5GrVp2GpWaM8Ne9yzHX9n3d5DFgsmeZAc1OQfg0DwFpP4e48QFL6T/pRjWoDtdXJ40q5
 rk0r1DxyD9LnKZ1fmEmQqRqetCQkOAuznNh1r34ZBNQ0POUBYAJhkVt63hoPwq67R4UDAIyUty0
 6y6mbkpj+GQeGMe/QKw==
X-Proofpoint-ORIG-GUID: yK0plLLHzTTLS_EBZhRkSHIVUE31BzNi
X-Proofpoint-GUID: yK0plLLHzTTLS_EBZhRkSHIVUE31BzNi
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bffae cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=lJYXmvEfkUnNybqJCKEA:9 a=QEXdDO2ut3YA:10
 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

U1NSLkNGSSBpcyBhIHJlYWQvd3JpdGUgYml0IHN0YXJ0aW5nIHdpdGggdjgzLCBidXQgdGhlIFNT
UiB3cml0ZSBtYXNrIHdhcwpzZXQgdG8gaW1tdXRhYmxlLgoKV2hlbiBhIGd1ZXN0IE9TIHJlc3Rv
cmVkIHRoZSBTU1Igb2YgYW4gaW5jb21pbmcgdGhyZWFkIHdpdGggQ0ZJIGJpdCBjbGVhcmVkLAp0
aGUgd3JpdGUgd2FzIGRyb3BwZWQgYW5kIHRoZSBzdGFsZSBDRkk9MSBvZiB0aGUgaW50ZXJydXB0
ZWQgdGhyZWFkIHdhcyBrZXB0LgpBIGxhdGVyIHJ0ZSB0aGVuIHJlc3RvcmVkIHRoYXQgc3RhdGUg
YW5kIHJhaXNlZCBhIHNwdXJpb3VzIENGSSBleGNlcHRpb24uCgpBbGxvdyBndWVzdCB3cml0ZXMg
dG8gU1NSLkNGSSBmb3IgdjgzIGFuZCBsYXRlci4gIEFsc28gbWFrZSBydGUgdGFrZQp0aGUgQ0ZJ
IHN0YXRlIGZyb20gdGhlIFNTUiB2YWx1ZSB3cml0dGVuIGJ5IHRoZSBzYW1lIHBhY2tldC4KCkZp
eGVzOiBlMzU4NjdiOWNhNTcgKCJ0YXJnZXQvaGV4YWdvbjogaW1wbGVtZW50IGNvbnRyb2wgZmxv
dyBpbnRlZ3JpdHkgKENGSSkiKQpTdWdnZXN0ZWQtYnk6IE1pY2hhZWwgTHVuZCA8bWx1bmRAcXRp
LnF1YWxjb21tLmNvbT4KUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJv
dXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4u
Y2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhhZ29uL2dlbl90Y2dfc3lzLmgg
fCA3ICsrKysrLS0KIHRhcmdldC9oZXhhZ29uL2dlbnB0ci5jICAgICAgfCAzICsrKwogMiBmaWxl
cyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEv
dGFyZ2V0L2hleGFnb24vZ2VuX3RjZ19zeXMuaCBiL3RhcmdldC9oZXhhZ29uL2dlbl90Y2dfc3lz
LmgKaW5kZXggYTNmMDdiZDQ3YjkuLjc3YThhMzU5ZTE1IDEwMDY0NAotLS0gYS90YXJnZXQvaGV4
YWdvbi9nZW5fdGNnX3N5cy5oCisrKyBiL3RhcmdldC9oZXhhZ29uL2dlbl90Y2dfc3lzLmgKQEAg
LTEzNiwxMCArMTM2LDEzIEBACiAgICAgZG8geyBcCiAgICAgICAgIFRDR3ZfaTMyIGNmaSA9IHRj
Z190ZW1wX25ld19pMzIoKTsgXAogICAgICAgICBUQ0d2X2kzMiBuZXdfc3NyID0gdGNnX3RlbXBf
bmV3X2kzMigpOyBcCi0gICAgICAgIHRjZ19nZW5fZXh0cmFjdF9pMzIoY2ZpLCBoZXhfdF9zcmVn
W0hFWF9TUkVHX1NTUl0sIFwKKyAgICAgICAgLyogQSB3cml0ZSB0byBTU1IgaW4gdGhlIHJ0ZSBw
YWNrZXQgZGV0ZXJtaW5lcyB0aGUgcmVzdG9yZWQgQ0ZJICovIFwKKyAgICAgICAgVENHdl9pMzIg
Y3VyX3NzciA9IGN0eC0+dF9zcmVnX25ld192YWx1ZVtIRVhfU1JFR19TU1JdID8gXAorICAgICAg
ICAgICAgY3R4LT50X3NyZWdfbmV3X3ZhbHVlW0hFWF9TUkVHX1NTUl0gOiBoZXhfdF9zcmVnW0hF
WF9TUkVHX1NTUl07IFwKKyAgICAgICAgdGNnX2dlbl9leHRyYWN0X2kzMihjZmksIGN1cl9zc3Is
IFwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZWdfZmllbGRfaW5mb1tTU1JfQ0ZJXS5v
ZmZzZXQsIDEpOyBcCiAgICAgICAgIGZTRVRfQ0ZJKGNmaSk7IFwKLSAgICAgICAgdGNnX2dlbl9k
ZXBvc2l0X3RsKG5ld19zc3IsIGhleF90X3NyZWdbSEVYX1NSRUdfU1NSXSwgXAorICAgICAgICB0
Y2dfZ2VuX2RlcG9zaXRfdGwobmV3X3NzciwgY3VyX3NzciwgXAogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgdGNnX2NvbnN0YW50X3RsKDApLCBcCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICByZWdfZmllbGRfaW5mb1tTU1JfRVhdLm9mZnNldCwgXAogICAgICAgICAgICAgICAgICAgICAg
ICAgICAgcmVnX2ZpZWxkX2luZm9bU1NSX0VYXS53aWR0aCk7IFwKZGlmZiAtLWdpdCBhL3Rhcmdl
dC9oZXhhZ29uL2dlbnB0ci5jIGIvdGFyZ2V0L2hleGFnb24vZ2VucHRyLmMKaW5kZXggOTBiNzFl
YmMwMTYuLmI1N2U5NzBkM2UzIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9nZW5wdHIuYwor
KysgYi90YXJnZXQvaGV4YWdvbi9nZW5wdHIuYwpAQCAtMjk5LDYgKzI5OSw5IEBAIHN0YXRpYyB2
b2lkIGdlbl9sb2dfc3JlZ193cml0ZShEaXNhc0NvbnRleHQgKmN0eCwgaW50IHJudW0sIFRDR3Zf
aTMyIHZhbCkKIHsKICAgICB1aW50MzJfdCByZWdfbWFzayA9IHNyZWdfaW1tdXRfbWFza3Nbcm51
bV07CiAKKyAgICBpZiAocm51bSA9PSBIRVhfU1JFR19TU1IgJiYgY3R4LT5oZXhfZGVmLT5oZXhf
dmVyc2lvbiA+PSBIRVhfVkVSX1Y4MykgeworICAgICAgICByZWdfbWFzayAmPSB+KDF1IDw8IHJl
Z19maWVsZF9pbmZvW1NTUl9DRkldLm9mZnNldCk7CisgICAgfQogICAgIGlmIChybnVtID09IEhF
WF9TUkVHX01PREVDVEwgfHwgcm51bSA9PSBIRVhfU1JFR19TWVNDRkcpIHsKICAgICAgICAgdHJh
bnNsYXRvcl9pb19zdGFydCgmY3R4LT5iYXNlKTsKICAgICB9Ci0tIAoyLjM0LjEKCg==

